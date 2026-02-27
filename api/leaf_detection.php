<?php
header("Content-Type: application/json");

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_FILES['file'])) {
    $url = 'http://127.0.0.1:5001/upload'; // Use IP and correct endpoint if changed
    $file_path = $_FILES['file']['tmp_name'];
    $file_name = $_FILES['file']['name'];
    $file_type = $_FILES['file']['type'];

    $curl = curl_init();
    $cfile = new CURLFile($file_path, $file_type, $file_name);
    $data = array('image' => $cfile); // Updated key to 'image' to match app.py

    curl_setopt($curl, CURLOPT_URL, $url);
    curl_setopt($curl, CURLOPT_POST, true);
    curl_setopt($curl, CURLOPT_POSTFIELDS, $data);
    curl_setopt($curl, CURLOPT_RETURNTRANSFER, true);
    curl_setopt($curl, CURLOPT_CONNECTTIMEOUT, 5); // 5 second timeout

    $response = curl_exec($curl);
    $error = curl_error($curl);
    $info = curl_getinfo($curl);
    curl_close($curl);

    if ($error || $info['http_code'] != 200) {
        http_response_code(500);
        echo json_encode([
            "status" => "error",
            "message" => "Leaf Detection Service Offline",
            "details" => $error ? $error : "HTTP " . $info['http_code'],
            "help" => "Make sure to run the Python service (app.py) using the instructions in USER_GUIDE.md"
        ]);
    }
    else {
        echo $response;
    }
}
else {
    http_response_code(400);
    echo json_encode(["status" => "error", "message" => "No file uploaded"]);
}
?>
