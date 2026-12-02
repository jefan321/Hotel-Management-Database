<?php
require 'auth.php';
require 'db.php';

$page_title = 'Dashboard';
$active = 'dashboard.php';

function one_value(mysqli $conn, string $sql) {
    $res = $conn->query($sql);
    return $res ? $res->fetch_row()[0] : 0;
}

$cards = [
    ['Hotel Branches',       one_value($conn, 'SELECT COUNT(*) FROM hotels'),                                              'card-blue',   null],
    ['Rooms',                one_value($conn, 'SELECT COUNT(*) FROM rooms'),                                               'card-teal',   'rooms.php'],
    ['Available Rooms',      one_value($conn, "SELECT COUNT(*) FROM rooms WHERE availability_status = 'Available'"),      'card-green',  'rooms.php'],
    ['Guests',               one_value($conn, 'SELECT COUNT(*) FROM guests'),                                              'card-purple', null],
    ['Active Reservations',  one_value($conn, "SELECT COUNT(*) FROM reservations WHERE reservation_status IN ('Confirmed','Checked-In')"), 'card-indigo', null],
    ['Employees',            one_value($conn, "SELECT COUNT(*) FROM employees WHERE employment_status = 'Active'"),        'card-orange', null],
    ['Rooms Under Maintenance', one_value($conn, "SELECT COUNT(*) FROM rooms WHERE availability_status = 'Under Maintenance'"), 'card-amber', 'rooms.php'],
    ['Revenue Collected (BDT)', number_format((float) one_value($conn, "SELECT COALESCE(SUM(final_amount),0) FROM bills WHERE payment_status = 'Paid'"), 2), 'card-red', null],
];
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Dashboard - Hotel Management System</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
<div class="container">
    <?php include 'nav.php'; ?>
    <p class="hint">Welcome back! Here's a quick snapshot of the hotel chain.</p>
    <div class="cards">
        <?php foreach ($cards as [$label, $value, $color, $link]): ?>
            <div class="card <?= $color ?>">
                <?php if ($link): ?><a href="<?= $link ?>"><?php endif; ?>
                <div class="num"><?= htmlspecialchars((string) $value) ?></div>
                <div class="label"><?= htmlspecialchars($label) ?></div>
                <?php if ($link): ?></a><?php endif; ?>
            </div>
        <?php endforeach; ?>
    </div>
</div>
</body>
</html>
