<?php
require 'auth.php';
require 'db.php';

$active = 'rooms.php';
$id = isset($_GET['id']) ? (int) $_GET['id'] : 0;     // 0 = create, >0 = update
$page_title = $id ? 'Edit Room' : 'Add New Room';
$error = '';

$types    = ['Single', 'Double', 'Deluxe', 'Suite'];
$statuses = ['Available', 'Occupied', 'Under Maintenance'];
$hotels   = $conn->query('SELECT hotel_id, hotel_name FROM hotels ORDER BY hotel_name')->fetch_all(MYSQLI_ASSOC);

// Default (empty) form values
$f = ['hotel_id' => '', 'room_number' => '', 'room_type' => 'Single', 'floor_number' => '',
      'capacity' => '', 'nightly_rate' => '', 'availability_status' => 'Available'];

// UPDATE mode: load the existing record
if ($id && $_SERVER['REQUEST_METHOD'] !== 'POST') {
    $stmt = $conn->prepare('SELECT hotel_id, room_number, room_type, floor_number, capacity, nightly_rate, availability_status
                            FROM rooms WHERE room_id = ?');
    $stmt->bind_param('i', $id);
    $stmt->execute();
    $row = $stmt->get_result()->fetch_assoc();
    $stmt->close();
    if (!$row) { header('Location: rooms.php'); exit; }
    $f = $row;
}

// CREATE / UPDATE: save the submitted form
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    check_csrf();
    foreach ($f as $key => $_) { $f[$key] = trim($_POST[$key] ?? ''); }

    if (in_array('', [$f['hotel_id'], $f['room_number'], $f['floor_number'], $f['capacity'], $f['nightly_rate']], true)) {
        $error = 'Please fill in all fields.';
    } elseif (!in_array($f['room_type'], $types, true) || !in_array($f['availability_status'], $statuses, true)) {
        $error = 'Invalid room type or status.';
    } elseif ((int) $f['capacity'] < 1 || !is_numeric($f['nightly_rate']) || $f['nightly_rate'] < 0) {
        $error = 'Capacity must be at least 1 and the rate cannot be negative.';
    } else {
        try {
            if ($id) {   // UPDATE
                $stmt = $conn->prepare('UPDATE rooms SET hotel_id=?, room_number=?, room_type=?, floor_number=?, capacity=?,
                                        nightly_rate=?, availability_status=? WHERE room_id=?');
                $stmt->bind_param('issiidsi', $f['hotel_id'], $f['room_number'], $f['room_type'], $f['floor_number'],
                                  $f['capacity'], $f['nightly_rate'], $f['availability_status'], $id);
                $msg = 'Room updated successfully.';
            } else {     // CREATE
                $stmt = $conn->prepare('INSERT INTO rooms (hotel_id, room_number, room_type, floor_number, capacity,
                                        nightly_rate, availability_status) VALUES (?, ?, ?, ?, ?, ?, ?)');
                $stmt->bind_param('issiids', $f['hotel_id'], $f['room_number'], $f['room_type'], $f['floor_number'],
                                  $f['capacity'], $f['nightly_rate'], $f['availability_status']);
                $msg = 'Room added successfully.';
            }
            $stmt->execute();
            $stmt->close();
            $_SESSION['flash'] = $msg;
            header('Location: rooms.php');
            exit;
        } catch (mysqli_sql_exception $e) {
            $error = ($e->getCode() == 1062) ? 'That room number already exists in this hotel.' : 'Could not save the room.';
        }
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title><?= htmlspecialchars($page_title) ?> - Hotel Management System</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
<div class="container">
    <?php include 'nav.php'; ?>
    <?php if ($error): ?><p class="msg error"><?= htmlspecialchars($error) ?></p><?php endif; ?>

    <form method="post" class="formgrid">
        <input type="hidden" name="csrf" value="<?= $_SESSION['csrf'] ?>">

        <div><label>Hotel Branch</label>
             <select name="hotel_id" required>
                <option value="">-- select --</option>
                <?php foreach ($hotels as $h): ?>
                    <option value="<?= $h['hotel_id'] ?>" <?= $f['hotel_id'] == $h['hotel_id'] ? 'selected' : '' ?>><?= htmlspecialchars($h['hotel_name']) ?></option>
                <?php endforeach; ?>
             </select></div>

        <div><label>Room Number</label>
             <input type="text" name="room_number" maxlength="10" value="<?= htmlspecialchars($f['room_number']) ?>" required></div>

        <div><label>Room Type</label>
             <select name="room_type">
                <?php foreach ($types as $t): ?>
                    <option <?= $f['room_type'] === $t ? 'selected' : '' ?>><?= $t ?></option>
                <?php endforeach; ?>
             </select></div>

        <div><label>Floor</label>
             <input type="number" min="0" name="floor_number" value="<?= htmlspecialchars($f['floor_number']) ?>" required></div>

        <div><label>Capacity (guests)</label>
             <input type="number" min="1" name="capacity" value="<?= htmlspecialchars($f['capacity']) ?>" required></div>

        <div><label>Nightly Rate (BDT)</label>
             <input type="number" step="0.01" min="0" name="nightly_rate" value="<?= htmlspecialchars($f['nightly_rate']) ?>" required></div>

        <div><label>Availability Status</label>
             <select name="availability_status">
                <?php foreach ($statuses as $s): ?>
                    <option <?= $f['availability_status'] === $s ? 'selected' : '' ?>><?= $s ?></option>
                <?php endforeach; ?>
             </select></div>

        <div class="formbtns">
            <button type="submit"><?= $id ? 'Update Room' : 'Save Room' ?></button>
            <a class="btn secondary" href="rooms.php">Cancel</a>
        </div>
    </form>
</div>
</body>
</html>
