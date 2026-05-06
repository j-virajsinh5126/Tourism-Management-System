<?php 
// ============================================================
// Database Configuration - Tours & Travels (TMS)
// ============================================================
// UPDATE THESE VALUES to match your MySQL Workbench setup:
//   DB_HOST : usually 'localhost' or '127.0.0.1'
//   DB_USER : your MySQL username (default: 'root')
//   DB_PASS : your MySQL password (leave empty '' if none)
//   DB_NAME : must match the database name in tms.sql ('tms')
// ============================================================

define('DB_HOST', 'localhost');
define('DB_USER', 'root');
define('DB_PASS', '');       // <-- Change if your root has a password
define('DB_NAME', 'tms');

// Establish database connection using PDO
try {
    $dbh = new PDO(
        "mysql:host=" . DB_HOST . ";dbname=" . DB_NAME . ";charset=utf8mb4",
        DB_USER,
        DB_PASS,
        array(
            PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_OBJ,
            PDO::MYSQL_ATTR_INIT_COMMAND => "SET NAMES 'utf8mb4'"
        )
    );
} catch (PDOException $e) {
    // Show a friendly error instead of crashing with raw PDO message
    die("<div style='font-family:sans-serif;padding:20px;background:#fff3f3;border:1px solid red;margin:20px;border-radius:5px;'>
        <h2 style='color:red'>&#10006; Database Connection Failed</h2>
        <p><strong>Error:</strong> " . htmlspecialchars($e->getMessage()) . "</p>
        <hr>
        <h3>How to fix:</h3>
        <ol>
            <li>Open <code>includes/config.php</code> (and <code>admin/includes/config.php</code>)</li>
            <li>Set <code>DB_USER</code> to your MySQL username</li>
            <li>Set <code>DB_PASS</code> to your MySQL password</li>
            <li>Make sure you imported <code>database/tms.sql</code> into MySQL Workbench</li>
            <li>Ensure MySQL server is running</li>
        </ol>
    </div>");
}
?>
