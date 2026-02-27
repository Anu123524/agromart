<?php
header("Content-Type: application/json");
require_once '../include/config.php';

$query = "SELECT p.*, c.category_name FROM product p LEFT JOIN category c ON p.categoryid = c.id WHERE p.status = 1";
$result = mysqli_query($conn, $query);

$products = [];
while ($row = mysqli_fetch_assoc($result)) {
    $products[] = $row;
}

echo json_encode([
    "status" => "success",
    "count" => count($products),
    "data" => $products
]);
?>
