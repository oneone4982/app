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