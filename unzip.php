<?php
$zipFile = 'backend.zip';
$extractPath = './';

if (!file_exists($zipFile)) {
    die("Error: $zipFile not found. Please make sure you uploaded it.");
}

$zip = new ZipArchive;
$res = $zip->open($zipFile);
if ($res === TRUE) {
    $zip->extractTo($extractPath);
    $zip->close();
    echo "<h1>Success!</h1>";
    echo "<p>The Laravel files have been extracted successfully.</p>";
    echo "<p>You can now delete <b>backend.zip</b> and <b>unzip.php</b> for security.</p>";
} else {
    echo "<h1>Error</h1>";
    echo "<p>Failed to extract the zip file. Error code: $res</p>";
}
?>
