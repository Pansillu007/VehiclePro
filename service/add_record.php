<?php
session_start();
include("../config/db.php");

if (!isset($_SESSION['user_id']) || $_SESSION['role'] != 'service') {
    header("Location: ../auth/login.php");
    exit();
}

/* ADD RECORD */
if (isset($_POST['add'])) {
    // Validate and sanitize inputs
    $vehicle = (int)$_POST['vehicle_id'];
    $date = trim($_POST['service_date']);
    $desc = trim($_POST['description']);
    $cost = (float)$_POST['cost'];
    
    // Validate service date format
    $date_obj = DateTime::createFromFormat('Y-m-d', $date);
    if (!$date_obj || $date_obj->format('Y-m-d') !== $date) {
        die('Invalid date format');
    }

    // Prepare statement to prevent SQL injection
    $stmt = $conn->prepare("INSERT INTO service_records
        (vehicle_id, service_date, description, cost)
        VALUES (?, ?, ?, ?)");
    $stmt->bind_param("issd", $vehicle, $date, $desc, $cost);
    
    if ($stmt->execute()) {
        header("Location: dashboard.php");
        exit();
    } else {
        $error = "Error adding service record: " . $conn->error;
    }
    
    $stmt->close();
}

/* VEHICLES */
$vehicles = $conn->query("SELECT * FROM vehicles");
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Service Record</title>
    <link href="../public/assets/app.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .logo {
            width: 50px;
            height: 50px;
            background-color: #191970;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
            font-size: 18px;
        }
    </style>
</head>
<body class="bg-gray-100 min-h-screen">
    <?php include('../partials/navbar.php'); ?>
    
    <div class="max-w-7xl mx-auto py-6 sm:px-6 lg:px-8">
        <div class="px-4 py-6 sm:px-0">
            <div class="max-w-2xl mx-auto">
                <div class="mb-8">
                    <div class="flex items-center mb-2">
                        <div class="w-10 h-10 rounded-full bg-blue-100 flex items-center justify-center mr-3">
                            <i class="fas fa-wrench text-blue-600"></i>
                        </div>
                        <h1 class="text-3xl font-bold text-gray-900">Add Service Record</h1>
                    </div>
                    <p class="text-gray-600 ml-13">Create a new service record for vehicle maintenance</p>
                </div>

                <div class="card">
                    <div class="px-6 py-5 border-b border-gray-100">
                        <h2 class="text-lg font-semibold text-gray-900">Service Details</h2>
                        <p class="text-sm text-gray-500 mt-1">Fill in the service information below</p>
                    </div>
                    <div class="p-6">
                        <form method="POST" class="space-y-6">
                            <div class="space-y-5">
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">Vehicle <span class="text-red-500">*</span></label>
                                    <select name="vehicle_id" required 
                                            class="input px-4 py-3">
                                        <option value="">Select a vehicle...</option>
                                        <?php while($v = $vehicles->fetch_assoc()) { ?>
                                            <option value="<?php echo $v['id']; ?>">
                                                <?php echo htmlspecialchars($v['reg_no']); ?> - <?php echo htmlspecialchars($v['model']); ?>
                                            </option>
                                        <?php } ?>
                                    </select>
                                    <p class="mt-1 text-sm text-gray-500">Choose the vehicle that received service</p>
                                </div>
                                
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">Service Date <span class="text-red-500">*</span></label>
                                    <input type="date" name="service_date" required 
                                           class="input px-4 py-3"
                                           value="<?php echo date('Y-m-d'); ?>">
                                    <p class="mt-1 text-sm text-gray-500">Date when the service was performed</p>
                                </div>
                                
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">Service Description <span class="text-red-500">*</span></label>
                                    <textarea name="description" required rows="4" 
                                              class="input px-4 py-3"
                                              placeholder="Describe the service performed..."></textarea>
                                    <p class="mt-1 text-sm text-gray-500">Detailed description of work done</p>
                                </div>
                                
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">Service Cost ($) <span class="text-red-500">*</span></label>
                                    <div class="relative">
                                        <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                            <span class="text-gray-500 sm:text-sm">$</span>
                                        </div>
                                        <input type="number" step="0.01" name="cost" required min="0"
                                               class="input pl-7 pr-4 py-3"
                                               placeholder="0.00">
                                    </div>
                                    <p class="mt-1 text-sm text-gray-500">Total cost for this service</p>
                                </div>
                            </div>
                            
                            <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3 pt-6 border-t border-gray-100">
                                <div class="text-sm text-gray-500">
                                    <span class="text-red-500">*</span> Required fields
                                </div>
                                <div class="flex space-x-3">
                                    <a href="dashboard.php" 
                                       class="btn-brand px-4 py-2 bg-gray-200 text-gray-700 hover:bg-gray-300 flex items-center">
                                        <i class="fas fa-times mr-2"></i> Cancel
                                    </a>
                                    <button type="submit" name="add" 
                                            class="btn-brand inline-flex items-center px-4 py-2 shadow-sm">
                                        <i class="fas fa-save mr-2"></i> Save Service Record
                                    </button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
        </div>
    </div>
</body>
</html>


