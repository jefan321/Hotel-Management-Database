<?php
session_start();
require 'db.php';

// Already logged in? Skip the form and go straight to the dashboard.
if (isset($_SESSION['user_id'])) {
    header('Location: dashboard.php');
    exit;
}

$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $username = trim($_POST['username'] ?? '');
    $password = $_POST['password'] ?? '';

    $stmt = $conn->prepare('SELECT user_id, username, password_hash FROM users WHERE username = ?');
    $stmt->bind_param('s', $username);
    $stmt->execute();
    $result = $stmt->get_result();

    // Same message for "unknown user" and "wrong password" so attackers learn nothing
    if (($row = $result->fetch_assoc()) && password_verify($password, $row['password_hash'])) {
        session_regenerate_id(true);               // prevents session fixation
        $_SESSION['user_id']  = $row['user_id'];
        $_SESSION['username'] = $row['username'];
        header('Location: dashboard.php');
        exit;
    }
    $error = 'Incorrect username or password.';
    $stmt->close();
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Login - Hotel Management System</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
<div class="auth-box">
    <h2>&#127976; Hotel Management - Login</h2>
    <?php if ($error): ?><p class="msg error"><?= htmlspecialchars($error) ?></p><?php endif; ?>
    <form method="post">
        <label>Username</label>
        <input type="text" name="username" required>
        <label>Password</label>
        <input type="password" name="password" required>
        <button type="submit">Login</button>
    </form>
    <p>No account yet? <a href="register.php">Register here</a></p>
</div>
</body>
</html>
