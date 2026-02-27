<?php
require_once 'include/config.php';
$sql = "SHOW TABLES";
$result = mysqli_query($conn, $sql);
if ($result) {
    echo "Connected successfully. Tables found:\n";
    while ($row = mysqli_fetch_row($result)) {
        echo "- " . $row[0] . "\n";
    }
}
else {
    echo "Connection failed or no tables found: " . mysqli_error($conn);
}
?>
