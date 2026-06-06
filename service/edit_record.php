<?php
session_start();
include("../config/db.php");

if (!isset($_SESSION['user_id']) || ($_SESSION['role'] != 'service' && $_SESSION['role'] != 'admin')) {
    header("Location: ../auth/login.php");
    exit();
}

// Get record ID from URL
$record_id = isset($_GET['id']) ? (int)$_GET['id'] : 0;

if ($record_id <= 0) {
    header("Location: ../admin/records.php");
    exit();
}

// Fetch the service record
$record_sql = "SELECT s.*, v.reg_no, v.model, u.name as owner_name 
               FROM service_records s 
               JOIN vehicles v ON s.vehicle_id = v.id 
               JOIN users u ON v.user_id = u.id 
               WHERE s.id = $record_id";

$record_result = $conn->query($record_sql);

if ($record_result->num_rows == 0) {
    header("Location: ../admin/records.php");
    exit();
}

$record = $record_result->fetch_assoc();

// Update record
if (isset($_POST['update'])) {
    $date = $_POST['service_date'];
    $desc = $_POST['description'];
    $cost = $_POST['cost'];
    
    // Use prepared statement to prevent SQL injection
    $stmt = $conn->prepare("UPDATE service_records SET service_date = ?, description = ?, cost = ? WHERE id = ?");
    $stmt->bind_param("ssdi", $date, $desc, $cost, $record_id);
    
    if ($stmt->execute()) {
        $success = "Service record updated successfully!";
        // Refresh the record data
        $record_result = $conn->query($record_sql);
        $record = $record_result->fetch_assoc();
    } else {
        $error = "Error updating record: " . $stmt->error;
    }
    $stmt->close();
}

// Delete record (POST request)
if (isset($_POST['delete'])) {
    // Use prepared statement to prevent SQL injection
    $stmt = $conn->prepare("DELETE FROM service_records WHERE id = ?");
    $stmt->bind_param("i", $record_id);
    
    if ($stmt->execute()) {
        header("Location: ../admin/records.php?deleted=1");
        exit();
    } else {
        $error = "Error deleting record: " . $stmt->error;
    }
    $stmt->close();
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Service Record</title>
    <link rel="stylesheet" href="../public/assets/app.css?v=<?php echo time(); ?>">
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
<body class="bg-gradient-to-br from-blue-50 via-indigo-50 to-purple-50 min-h-screen">
    <?php include('../partials/navbar.php'); ?>
    
    <!-- Animated background elements -->
    <div class="fixed inset-0 overflow-hidden pointer-events-none -z-10">
        <div class="absolute top-1/4 left-1/4 w-64 h-64 bg-blue-200 rounded-full mix-blend-multiply filter blur-xl opacity-20 animate-blob"></div>
        <div class="absolute top-1/3 right-1/4 w-64 h-64 bg-indigo-200 rounded-full mix-blend-multiply filter blur-xl opacity-20 animate-blob animation-delay-2000"></div>
        <div class="absolute bottom-1/4 left-1/3 w-64 h-64 bg-purple-200 rounded-full mix-blend-multiply filter blur-xl opacity-20 animate-blob animation-delay-4000"></div>
    </div>

    <div class="max-w-7xl mx-auto py-6 sm:px-6 lg:px-8">
        <div class="px-4 py-6 sm:px-0">
            <div class="max-w-2xl mx-auto">
                <div class="mb-8 animate-fadeIn">
                    <div class="flex items-center mb-2">
                        <div class="w-12 h-12 rounded-xl bg-gradient-to-r from-blue-500 to-indigo-600 flex items-center justify-center mr-4 shadow-lg">
                            <i class="fas fa-edit text-white text-xl"></i>
                        </div>
                        <h1 class="text-3xl font-bold text-gray-900">Edit Service Record</h1>
                    </div>
                    <p class="text-gray-600 ml-16">Update service record details for <?php echo htmlspecialchars($record['reg_no']); ?></p>
                </div>

                <?php if (isset($success)): ?>
                    <div class="alert-success mb-6">
                        <div class="flex items-center">
                            <i class="fas fa-check-circle text-green-500 mr-2"></i>
                            <span><?php echo htmlspecialchars($success); ?></span>
                        </div>
                    </div>
                <?php endif; ?>

                <?php if (isset($error)): ?>
                    <div class="alert-error mb-6">
                        <div class="flex items-center">
                            <i class="fas fa-exclamation-circle text-red-500 mr-2"></i>
                            <span><?php echo htmlspecialchars($error); ?></span>
                        </div>
                    </div>
                <?php endif; ?>

                <!-- Record Details Card -->
                <div class="card mb-8">
                    <div class="px-6 py-5 border-b border-gray-100 bg-gradient-to-r from-gray-50 to-gray-100">
                        <h2 class="text-lg font-semibold text-gray-900">Current Record Information</h2>
                        <p class="text-sm text-gray-500 mt-1">Vehicle and service details</p>
                    </div>
                    <div class="p-6">
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                            <div>
                                <label class="form-label">Vehicle Registration</label>
                                <div class="px-4 py-3 bg-gray-50 rounded-lg">
                                    <span class="font-medium"><?php echo htmlspecialchars($record['reg_no']); ?></span>
                                </div>
                            </div>
                            <div>
                                <label class="form-label">Vehicle Model</label>
                                <div class="px-4 py-3 bg-gray-50 rounded-lg">
                                    <span class="font-medium"><?php echo htmlspecialchars($record['model']); ?></span>
                                </div>
                            </div>
                            <div>
                                <label class="form-label">Owner Name</label>
                                <div class="px-4 py-3 bg-gray-50 rounded-lg">
                                    <span class="font-medium"><?php echo htmlspecialchars($record['owner_name']); ?></span>
                                </div>
                            </div>
                            <div>
                                <label class="form-label">Service Date</label>
                                <div class="px-4 py-3 bg-gray-50 rounded-lg">
                                    <span class="font-medium"><?php echo $record['service_date']; ?></span>
                                </div>
                            </div>
                        </div>
                        <div class="mt-4">
                            <label class="form-label">Service Description</label>
                            <div class="px-4 py-3 bg-gray-50 rounded-lg">
                                <p class="text-gray-700"><?php echo htmlspecialchars($record['description']); ?></p>
                            </div>
                        </div>
                        <div class="mt-4">
                            <label class="form-label">Service Cost</label>
                            <div class="px-4 py-3 bg-gray-50 rounded-lg">
                                <span class="text-lg font-bold text-green-600">$<?php echo number_format($record['cost'], 2); ?></span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Edit Form -->
                <div class="card mb-8">
                    <div class="px-6 py-5 border-b border-gray-100 bg-gradient-to-r from-gray-50 to-gray-100">
                        <h2 class="text-lg font-semibold text-gray-900">Update Service Record</h2>
                        <p class="text-sm text-gray-500 mt-1">Modify the service information below</p>
                    </div>
                    <div class="p-6">
                        <form method="POST" class="space-y-6">
                            <div class="space-y-5">
                                <div>
                                    <label class="form-label">Service Date <span class="text-red-500">*</span></label>
                                    <input type="date" name="service_date" required 
                                           class="input"
                                           value="<?php echo $record['service_date']; ?>">
                                </div>
                                
                                <div>
                                    <label class="form-label">Service Description <span class="text-red-500">*</span></label>
                                    <textarea name="description" required rows="4" 
                                              class="input"
                                              placeholder="Describe the service performed..."><?php echo htmlspecialchars($record['description']); ?></textarea>
                                </div>
                                
                                <div>
                                    <label class="form-label">Service Cost ($) <span class="text-red-500">*</span></label>
                                    <div class="relative">
                                        <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                            <span class="text-gray-500 sm:text-sm">$</span>
                                        </div>
                                        <input type="number" step="0.01" name="cost" required min="0"
                                               class="input pl-7 pr-4 py-3"
                                               placeholder="0.00"
                                               value="<?php echo $record['cost']; ?>">
                                    </div>
                                </div>
                            </div>
                            
                            <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3 pt-6 border-t border-gray-100">
                                <div class="text-sm text-gray-500">
                                    <span class="text-red-500">*</span> Required fields
                                </div>
                                <div class="flex space-x-3">
                                    <a href="../admin/records.php" 
                                       class="btn-brand bg-gray-200 text-gray-700 hover:bg-gray-300">
                                        <i class="fas fa-times mr-2"></i> Cancel
                                    </a>
                                    <button type="submit" name="update" 
                                            class="btn-brand">
                                        <i class="fas fa-save mr-2"></i> Update Record
                                    </button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>

                <!-- Delete Section -->
                <div class="card bg-red-50 border border-red-200 p-6">
                    <div class="flex items-start">
                        <div class="flex-shrink-0">
                            <i class="fas fa-exclamation-triangle text-red-500 text-xl"></i>
                        </div>
                        <div class="ml-4">
                            <h3 class="text-lg font-medium text-red-800">Delete Service Record</h3>
                            <p class="mt-2 text-red-700">
                                This action cannot be undone. This will permanently delete the service record.
                            </p>
                            <form method="POST" class="mt-4" onsubmit="return confirm('Are you sure you want to delete this service record? This action cannot be undone.')">
                                <button type="submit" name="delete" 
                                        class="btn-brand inline-flex items-center px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition shadow-sm">
                                    <i class="fas fa-trash mr-2"></i> Delete Record
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>

