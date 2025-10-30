<?php
// MySQL Database Connection Script

$host = 'localhost'; // Change this to your MySQL host
$username = 'your_username'; // Change this to your MySQL username
$password = 'your_password'; // Change this to your MySQL password
$database = 'your_database'; // Change this to your database name

try {
    // Create a new PDO instance
    $pdo = new PDO("mysql:host=$host;dbname=$database", $username, $password);
    
    // Set the PDO error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    echo "Connected successfully to MySQL database!";
    
    // You can add your database operations here
    
} catch(PDOException $e) {
    echo "Connection failed: " . $e->getMessage();
}

// Close the connection
$pdo = null;
?>
