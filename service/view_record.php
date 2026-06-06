<?php
session_start();
include("../config/db.php");

if (!isset($_SESSION['user_id']) || !in_array($_SESSION['role'], ['admin', 'service', 'owner'])) {
    header("Location: ../auth/login.php");
    exit();
}

// Get record ID from URL
$record_id = isset($_GET['id']) ? (int)$_GET['id'] : 0;

if ($record_id <= 0) {
    if ($_SESSION['role'] == 'admin') {
        header("Location: ../admin/records.php");
    } else {
        header("Location: dashboard.php");
    }
    exit();
}

// Fetch the service record with proper joins
$record_sql = "SELECT s.*, v.reg_no, v.model, v.year, u.name as owner_name, u.email as owner_email 
               FROM service_records s 
               JOIN vehicles v ON s.vehicle_id = v.id 
               JOIN users u ON v.user_id = u.id 
               WHERE s.id = $record_id";

// For owner role, only show their own records
if ($_SESSION['role'] == 'owner') {
    $record_sql .= " AND u.id = " . $_SESSION['user_id'];
}

$record_result = $conn->query($record_sql);

if ($record_result->num_rows == 0) {
    if ($_SESSION['role'] == 'admin') {
        header("Location: ../admin/records.php");
    } else {
        header("Location: dashboard.php");
    }
    exit();
}

$record = $record_result->fetch_assoc();
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Service Record Details</title>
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
            <div class="max-w-4xl mx-auto">
                <div class="mb-8 animate-fadeIn">
                    <div class="flex items-center justify-between flex-wrap gap-4">
                        <div>
                            <div class="flex items-center mb-2">
                                <div class="w-12 h-12 rounded-xl bg-gradient-to-r from-blue-500 to-indigo-600 flex items-center justify-center mr-4 shadow-lg">
                                    <i class="fas fa-file-invoice text-white text-xl"></i>
                                </div>
                                <h1 class="text-3xl font-bold text-gray-900">Service Record Details</h1>
                            </div>
                            <p class="text-gray-600 ml-16">Detailed information for service record #<?php echo $record_id; ?></p>
                        </div>
                        <div class="flex items-center space-x-3">
                            <div class="px-3 py-1 bg-green-100 text-green-800 rounded-full text-sm font-medium flex items-center">
                                <div class="w-2 h-2 bg-green-500 rounded-full mr-2 animate-pulse"></div>
                                Record #<?php echo $record_id; ?>
                            </div>
                            <div class="text-sm text-gray-500 bg-white px-3 py-1 rounded-lg shadow-sm">
                                <?php echo date('M d, Y', strtotime($record['service_date'])); ?>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Record Details Grid -->
                <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
                    <!-- Main Details -->
                    <div class="lg:col-span-2 space-y-6">
                        <!-- Service Information -->
                        <div class="dashboard-card">
                            <div class="card-header">
                                <div class="flex items-center mb-1">
                                    <div class="w-8 h-8 rounded-lg bg-gradient-to-r from-blue-500 to-indigo-600 flex items-center justify-center mr-3">
                                        <i class="fas fa-wrench text-white text-sm"></i>
                                    </div>
                                    <h2 class="text-lg font-semibold text-gray-900">Service Information</h2>
                                </div>
                                <p class="text-sm text-gray-500 ml-11">Details about the service performed</p>
                            </div>
                            <div class="card-body">
                                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                                    <div>
                                        <label class="form-label">Service Date</label>
                                        <div class="px-4 py-3 bg-gray-50 rounded-lg">
                                            <div class="flex items-center">
                                                <i class="fas fa-calendar text-blue-500 mr-2"></i>
                                                <span class="font-medium"><?php echo date('F j, Y', strtotime($record['service_date'])); ?></span>
                                            </div>
                                        </div>
                                    </div>
                                    <div>
                                        <label class="form-label">Service Cost</label>
                                        <div class="px-4 py-3 bg-green-50 rounded-lg">
                                            <div class="flex items-center">
                                                <i class="fas fa-dollar-sign text-green-500 mr-2"></i>
                                                <span class="text-lg font-bold text-green-600">$<?php echo number_format($record['cost'], 2); ?></span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="mt-6">
                                    <label class="form-label">Service Description</label>
                                    <div class="px-4 py-3 bg-gray-50 rounded-lg">
                                        <p class="text-gray-700 leading-relaxed"><?php echo nl2br(htmlspecialchars($record['description'])); ?></p>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Vehicle Information -->
                        <div class="dashboard-card">
                            <div class="card-header">
                                <div class="flex items-center mb-1">
                                    <div class="w-8 h-8 rounded-lg bg-gradient-to-r from-green-500 to-emerald-600 flex items-center justify-center mr-3">
                                        <i class="fas fa-car text-white text-sm"></i>
                                    </div>
                                    <h2 class="text-lg font-semibold text-gray-900">Vehicle Information</h2>
                                </div>
                                <p class="text-sm text-gray-500 ml-11">Details about the serviced vehicle</p>
                            </div>
                            <div class="card-body">
                                <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
                                    <div>
                                        <label class="form-label">Registration Number</label>
                                        <div class="px-4 py-3 bg-gray-50 rounded-lg">
                                            <div class="flex items-center">
                                                <i class="fas fa-id-card text-blue-500 mr-2"></i>
                                                <span class="font-medium"><?php echo htmlspecialchars($record['reg_no']); ?></span>
                                            </div>
                                        </div>
                                    </div>
                                    <div>
                                        <label class="form-label">Vehicle Model</label>
                                        <div class="px-4 py-3 bg-gray-50 rounded-lg">
                                            <div class="flex items-center">
                                                <i class="fas fa-car text-green-500 mr-2"></i>
                                                <span class="font-medium"><?php echo htmlspecialchars($record['model']); ?></span>
                                            </div>
                                        </div>
                                    </div>
                                    <div>
                                        <label class="form-label">Manufacture Year</label>
                                        <div class="px-4 py-3 bg-gray-50 rounded-lg">
                                            <div class="flex items-center">
                                                <i class="fas fa-calendar-alt text-purple-500 mr-2"></i>
                                                <span class="font-medium"><?php echo $record['year']; ?></span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Sidebar -->
                    <div class="space-y-6">
                        <!-- Owner Information -->
                        <div class="dashboard-card">
                            <div class="card-header">
                                <div class="flex items-center mb-1">
                                    <div class="w-8 h-8 rounded-lg bg-gradient-to-r from-purple-500 to-pink-600 flex items-center justify-center mr-3">
                                        <i class="fas fa-user text-white text-sm"></i>
                                    </div>
                                    <h2 class="text-lg font-semibold text-gray-900">Owner Information</h2>
                                </div>
                                <p class="text-sm text-gray-500 ml-11">Vehicle owner details</p>
                            </div>
                            <div class="card-body">
                                <div class="space-y-4">
                                    <div>
                                        <label class="form-label">Owner Name</label>
                                        <div class="px-4 py-2 bg-gray-50 rounded-lg">
                                            <div class="flex items-center">
                                                <i class="fas fa-user-circle text-purple-500 mr-2"></i>
                                                <span class="font-medium"><?php echo htmlspecialchars($record['owner_name']); ?></span>
                                            </div>
                                        </div>
                                    </div>
                                    <div>
                                        <label class="form-label">Contact Email</label>
                                        <div class="px-4 py-2 bg-gray-50 rounded-lg">
                                            <div class="flex items-center">
                                                <i class="fas fa-envelope text-blue-500 mr-2"></i>
                                                <span class="text-sm"><?php echo htmlspecialchars($record['owner_email']); ?></span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Action Buttons -->
                        <div class="dashboard-card">
                            <div class="card-header">
                                <div class="flex items-center mb-1">
                                    <div class="w-8 h-8 rounded-lg bg-gradient-to-r from-yellow-500 to-orange-600 flex items-center justify-center mr-3">
                                        <i class="fas fa-cogs text-white text-sm"></i>
                                    </div>
                                    <h2 class="text-lg font-semibold text-gray-900">Actions</h2>
                                </div>
                                <p class="text-sm text-gray-500 ml-11">Manage this record</p>
                            </div>
                            <div class="card-body space-y-3">
                                <?php if ($_SESSION['role'] == 'admin' || $_SESSION['role'] == 'service'): ?>
                                    <a href="edit_record.php?id=<?php echo $record_id; ?>" 
                                       class="btn-brand">
                                        <i class="fas fa-edit mr-2"></i> Edit Record
                                    </a>
                                <?php endif; ?>
                                
                                <a href="#" 
                                   class="flex items-center justify-center px-4 py-3 bg-gray-200 text-gray-800 rounded-lg hover:bg-gray-300 transition shadow-sm"
                                   onclick="window.print(); return false;">
                                    <i class="fas fa-print mr-2"></i> Print Record
                                </a>
                                
                                <?php if ($_SESSION['role'] == 'admin'): ?>
                                    <a href="../admin/records.php" 
                                       class="flex items-center justify-center px-4 py-3 bg-gray-600 text-white rounded-lg hover:bg-gray-700 transition shadow-sm">
                                        <i class="fas fa-arrow-left mr-2"></i> Back to Records
                                    </a>
                                <?php else: ?>
                                    <a href="dashboard.php" 
                                       class="flex items-center justify-center px-4 py-3 bg-gray-600 text-white rounded-lg hover:bg-gray-700 transition shadow-sm">
                                        <i class="fas fa-arrow-left mr-2"></i> Back to Dashboard
                                    </a>
                                <?php endif; ?>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>

