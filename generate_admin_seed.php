<?php
// generate_admin_seed.php
// Usage (from project root with PHP installed):
// 1) Print the INSERT statement: php generate_admin_seed.php
// 2) Append into attendance_system.sql: php generate_admin_seed.php --append

$username = 'Nabila';
$email = 'nabila@gmail.com';
$password = 'Nabila@123';


$hash = password_hash($password, PASSWORD_DEFAULT);
$insert = "\n-- Seed default admin user\nINSERT INTO `admin_users` (`username`,`email`,`password`,`created_at`) VALUES (" .
    $GLOBALS['pdo_quote']($username) . ", " . $GLOBALS['pdo_quote']($email) . ", '" . $hash . "', NOW());\n";

// Simple quoting helper (PDO::quote unavailable here), use addslashes and wrap with single quotes
function quote_sql($val) {
    return "'" . addslashes($val) . "'";
}

$insert = "\n-- Seed default admin user\nINSERT INTO `admin_users` (`username`,`email`,`password`,`created_at`) VALUES (" .
    quote_sql($username) . ", " . quote_sql($email) . ", '" . $hash . "', NOW());\n";

if (in_array('--append', $argv)) {
    $file = __DIR__ . DIRECTORY_SEPARATOR . 'attendance_system.sql';
    if (is_writable($file)) {
        file_put_contents($file, $insert, FILE_APPEND | LOCK_EX);
        echo "Appended seed to attendance_system.sql\n";
    } else {
        echo "Cannot write to attendance_system.sql. Here is the INSERT:\n\n" . $insert;
    }
} else {
    echo $insert;
}

?>