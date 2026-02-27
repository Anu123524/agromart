<?php
header("Content-Type: application/json");
require_once '../include/config.php';

$query = "SELECT * FROM category WHERE status = 1";
$result = mysqli_query($conn, $query);

$categories = [];
while ($row = mysqli_fetch_assoc($result)) {
    $categories[] = $row;
}

echo json_encode([
    "status" => "success",
    "count" => count($categories),
    "data" => $categories
]);
?>
