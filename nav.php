<?php
// Shared header + menu. Set $page_title and $active before including.
$menu = [
    'dashboard.php' => 'Dashboard',
    'rooms.php'     => 'Rooms',
];
?>
<div class="topbar">
    <h1>&#127976; <?= htmlspecialchars($page_title) ?></h1>
    <div class="userbox">
        Logged in as <strong><?= htmlspecialchars($_SESSION['username']) ?></strong>
        | <a href="logout.php">Logout</a>
    </div>
</div>
<div class="menu">
    <?php foreach ($menu as $file => $label): ?>
        <a href="<?= $file ?>" class="<?= $active === $file ? 'active' : '' ?>"><?= $label ?></a>
    <?php endforeach; ?>
</div>
