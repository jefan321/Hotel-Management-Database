<?php
require 'auth.php';
require 'db.php';

$page_title = 'Room Management';
$active = 'rooms.php';
$flash = $_SESSION['flash'] ?? '';
unset($_SESSION['flash']);
$error = '';

// ---- DELETE (POST only, CSRF-protected) ----
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['delete_id'])) {
    check_csrf();
    $id = (int) $_POST['delete_id'];
    try {
        $stmt = $conn->prepare('DELETE FROM rooms WHERE room_id = ?');
        $stmt->bind_param('i', $id);
        $stmt->execute();
        $stmt->close();
        $_SESSION['flash'] = 'Room deleted successfully.';
        header('Location: rooms.php');
        exit;
    } catch (mysqli_sql_exception $e) {
        // 1451 = a foreign key (reservations) still points to this room
        $error = ($e->getCode() == 1451)
            ? 'This room cannot be deleted because it has reservations.'
            : 'Could not delete the room.';
    }
}

// ---- READ ----
$result = $conn->query(
    "SELECT r.room_id, h.hotel_name, r.room_number, r.room_type, r.floor_number,
            r.capacity, r.nightly_rate, r.availability_status
     FROM rooms r
     JOIN hotels h ON r.hotel_id = h.hotel_id
     ORDER BY h.hotel_name, r.room_number"
);
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Room Management - Hotel Management System</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
<div class="container">
    <?php include 'nav.php'; ?>

    <?php if ($flash): ?><p class="msg success"><?= htmlspecialchars($flash) ?></p><?php endif; ?>
    <?php if ($error): ?><p class="msg error"><?= htmlspecialchars($error) ?></p><?php endif; ?>

    <a class="btn" href="room_form.php">+ Add New Room</a>

    <table>
        <tr>
            <th>ID</th><th>Hotel</th><th>Room No.</th><th>Type</th><th>Floor</th>
            <th>Capacity</th><th>Nightly Rate</th><th>Status</th><th>Actions</th>
        </tr>
        <?php while ($row = $result->fetch_assoc()): ?>
        <tr>
            <td><?= $row['room_id'] ?></td>
            <td><?= htmlspecialchars($row['hotel_name']) ?></td>
            <td><strong><?= htmlspecialchars($row['room_number']) ?></strong></td>
            <td><?= htmlspecialchars($row['room_type']) ?></td>
            <td><?= (int) $row['floor_number'] ?></td>
            <td><?= (int) $row['capacity'] ?></td>
            <td><?= number_format($row['nightly_rate'], 2) ?></td>
            <td><span class="badge s-<?= strtolower(str_replace(' ', '', $row['availability_status'])) ?>"><?= htmlspecialchars($row['availability_status']) ?></span></td>
            <td class="actions">
                <a href="room_form.php?id=<?= $row['room_id'] ?>">Edit</a> |
                <form method="post" onsubmit="return confirm('Delete room <?= htmlspecialchars($row['room_number']) ?>?');">
                    <input type="hidden" name="csrf" value="<?= $_SESSION['csrf'] ?>">
                    <input type="hidden" name="delete_id" value="<?= $row['room_id'] ?>">
                    <button type="submit" class="linkbtn">Delete</button>
                </form>
            </td>
        </tr>
        <?php endwhile; ?>
    </table>
</div>
</body>
</html>
