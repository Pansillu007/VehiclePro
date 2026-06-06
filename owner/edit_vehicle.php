<?php
session_start();
include("../config/db.php");

if (!isset($_SESSION['user_id']) || $_SESSION['role'] != 'owner') {
    header("Location: ../auth/login.php");
    exit();
}

$id = $_GET['id'];

/* UPDATE */
if (isset($_POST['update'])) {
    $reg   = $_POST['reg_no'];
    $model = $_POST['model'];
    $year  = $_POST['year'];

    $conn->query("UPDATE vehicles SET
        reg_no='$reg', model='$model', year=$year
        WHERE id=$id");
    header("Location: vehicles.php");
    exit();
}

/* FETCH */
$result = $conn->query("SELECT * FROM vehicles WHERE id=$id");
$vehicle = $result->fetch_assoc();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Vehicle</title>
    <link href="../public/assets/app.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="bg-gray-100 min-h-screen">
<div class="container mx-auto px-4 py-8 max-w-2xl">
    <h2 class="text-3xl font-bold mb-6">Edit Vehicle</h2>

    <div class="bg-white p-6 rounded-lg shadow-md">
        <form method="POST" class="space-y-4">
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Registration Number</label>
                <input type="text" name="reg_no" value="<?php echo htmlspecialchars($vehicle['reg_no']); ?>" required class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
            </div>
            
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Model</label>
                <input type="text" name="model" value="<?php echo htmlspecialchars($vehicle['model']); ?>" required class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
            </div>
            
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Year</label>
                <input type="number" name="year" value="<?php echo $vehicle['year']; ?>" required class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
            </div>
            
            <div class="flex space-x-4 pt-4">
                <button type="submit" name="update" class="btn-brand">
                    <i class="fas fa-save mr-2"></i> Update Vehicle
                </button>
                
                <a href="vehicles.php" class="inline-flex items-center px-4 py-2 bg-gray-600 text-white rounded-md hover:bg-gray-700 transition">
                    <i class="fas fa-arrow-left mr-2"></i> Cancel
                </a>
            </div>
        </form>
    </div>
</div>
</body>
</html>

