<?php
require 'db.php';
$stmt = $pdo->query("SELECT id, title, department FROM courses ORDER BY title ASC");
header('Content-Type: application/json');
echo json_encode($stmt->fetchAll(PDO::FETCH_ASSOC));
