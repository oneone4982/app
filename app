# How to use
This project use lamp server from docker
use this  command for run
docker compose up -d

<?php

$servername = "localhost";
$username = "root";
$password = "";
$database = "shop";

$conn = new mysqli($servername, $username, $password, $database);
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

function getSql($sql) {
    global $conn;
    $result = $conn->query($sql);
    if ($result === false) {
        die("Error executing query: " . $conn->error);
    }
    return $result;
}
function executeSql($sql) {
    global $conn;
    if ($conn->query($sql) === false) {
        die("Error executing query: " . $conn->error);
    }
}
?>

services:
  lamp:
    image: mattrayner/lamp:latest
    ports:
      - "80:80"
    volumes:
      - ./:/app
    environment:
      - MYSQL_ROOT_PASSWORD=""
      - MYSQL_DATABASE=shop
      - MYSQL_USER=admin
      - MYSQL_PASSWORD=Passw1234
    restart: unless-stopped

<php include('connect.php'); ?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Document</title>
</head>
<body>
    <h1>Edit Product</h1>
    <?php
    if (isset($_GET['id'])) {
        echo "No product ID provided.";
        exit();
    }
    $id = (int)$_GET['id'];
    $sql = "SELECT * FROM Products WHERE ProductID = $id";
    $result = getSql($sql);
    if ($result->num_rows === 0) {
        echo "Product not found.";
        exit();
    }
    $product = $result->fetch_assoc();
    ?>
    <form action="" method="post">
    
</body>
</html>
index.php
<?php include('connect.php'); ?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Document</title>
</head>
<body>
<h1>Products</h1>
<div><form action="" method="post">
<input type="text" name="search" id="search">
<button type="submit">Search</button>
</form>
<button type="button" onclick="document.location.href='new.php'">เพิ่มสินค้า</button>
</div>
<table style="width: 100%; border: 1px solid black;">
<tr>
<th>ProductID</th>
<th>ProductName</th>
<th>Picture</th>
<th>Category</th>
<th>ProductDescription</th>
<th>Price</th>
<th>QuantityStock</th>
</tr>
<?php
$sql = "SELECT * FROM Products";
if (isset($_POST['search']) && !empty($_POST['search'])) {
$search = $conn->real_escape_string($_POST['search']);
$sql .= " WHERE ProductName LIKE '%$search%' OR Category LIKE '%$search%' OR ProductDescription LIKE '%$search%'";
}
$result = getSql($sql);
while ($row = $result->fetch_assoc()) {
?><tr>
<td><?=$row['ProductID']?></td>
<td><a href="edit.php?id=<?=$row['ProductID']?>"><?=$row['ProductName']?></a></td>
<td><?=$row['Picture']?></td>
<td><?=$row['Category']?></td>
<td><?=$row['ProductDescription']?></td>
<td><?=$row['Price']?></td>
<td><?=$row['QuantityStock']?></td>
<?php
}
?>
</table>
</body>
</html>
-- สร้างฐานข้อมูล
CREATE DATABASE IF NOT EXISTS shop;
USE shop;

-- สร้างตาราง Products
CREATE TABLE IF NOT EXISTS Products (
  ProductID INT AUTO_INCREMENT PRIMARY KEY,
  ProductName VARCHAR(50) NOT NULL,
  Picture VARCHAR(100) NOT NULL,
  Category VARCHAR(50) NOT NULL,
  ProductDescription VARCHAR(250) NOT NULL,
  Price INT(4) NOT NULL,
  QuantityStock INT(3) NOT NULL
);

-- เพิ่มข้อมูลตัวอย่าง
INSERT INTO Products (ProductName, Picture, Category, ProductDescription, Price, QuantityStock) VALUES
('Amazon Echo', 'https://images-na.ssl-images-amazon.com/images/I/3179gtvccaL.jpg', 'Voice', 'Use your voice to control your smart devices.', 9999, 45),
('Smart Bulb LED', 'https://images-na.ssl-images-amazon.com/images/I/51FEw2zVPIL.jpg', 'Lighting', 'Smart WiFi LED bulb with color control.', 599, 120),
('Smart Plug', 'https://images-na.ssl-images-amazon.com/images/I/31n+-ZePXaL.jpg', 'Accessories', 'WiFi Smart Plug Socket with timer control.', 299, 200),
('Wireless Speaker', 'https://images-na.ssl-images-amazon.com/images/I/51bUoI3oj2L.jpg', 'Audio', 'Portable Bluetooth wireless speaker.', 1299, 78),
('Smart Door Lock', 'https://images-na.ssl-images-amazon.com/images/I/410HAbQCjEL.jpg', 'Security', 'Fingerprint and password smart door lock.', 2999, 32);
