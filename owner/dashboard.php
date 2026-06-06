<?php
session_start();
if (!isset($_SESSION['user_id']) || $_SESSION['role'] != 'owner') {
    header("Location: ../auth/login.php");
    exit();
}

include("../config/db.php");

// Get user's vehicles count
$user_id = $_SESSION['user_id'];
$vehicle_count = $conn->query("SELECT COUNT(*) as count FROM vehicles WHERE user_id = $user_id")->fetch_assoc()['count'];

// Get service history count
$service_count = $conn->query("SELECT COUNT(*) as count FROM service_records WHERE vehicle_id IN (SELECT id FROM vehicles WHERE user_id = $user_id)")->fetch_assoc()['count'];
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Owner Dashboard</title>
    <link href="../public/assets/app.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .overlap-cards {
            margin-right: -2rem;
            z-index: 10;
        }
        .overlap-cards:nth-child(2) {
            margin-right: -1rem;
            z-index: 20;
        }
        .overlap-cards:nth-child(3) {
            margin-right: 0;
            z-index: 30;
        }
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
            <div class="mb-8 animate-fadeIn">
                <div class="flex items-center justify-between flex-wrap gap-4">
                    <div>
                        <div class="flex items-center mb-2">
                            <div class="w-12 h-12 rounded-xl bg-gradient-to-r from-blue-500 to-indigo-600 flex items-center justify-center mr-4 shadow-lg">
                                <i class="fas fa-car text-white text-xl"></i>
                            </div>
                            <h1 class="text-3xl font-bold text-gray-900">Owner Dashboard</h1>
                        </div>
                        <p class="text-gray-600 ml-16">Welcome back, <?php echo htmlspecialchars($_SESSION['name']); ?>! Manage your vehicles and track service history</p>
                    </div>
                    <div class="flex items-center space-x-3">
                        <div class="px-3 py-1 bg-green-100 text-green-800 rounded-full text-sm font-medium flex items-center">
                            <div class="w-2 h-2 bg-green-500 rounded-full mr-2 animate-pulse"></div>
                            <?php echo $vehicle_count; ?> Vehicles
                        </div>
                        <div class="text-sm text-gray-500 bg-white px-3 py-1 rounded-lg shadow-sm">
                            <?php echo date('M d, Y'); ?>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Stats Grid -->
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6 mb-8">
                <!-- Vehicles Card -->
                <div class="bg-white rounded-2xl shadow-lg border border-gray-100 overflow-hidden hover:shadow-xl transition-all duration-300 transform hover:-translate-y-1 group">
                    <div class="p-6 relative overflow-hidden">
                        <div class="absolute inset-0 bg-gradient-to-r from-blue-500/5 to-cyan-500/5 opacity-0 group-hover:opacity-100 transition-opacity duration-300"></div>
                        <div class="relative z-10">
                            <div class="flex items-center justify-between mb-4">
                                <div class="flex-shrink-0">
                                    <div class="w-14 h-14 rounded-xl bg-gradient-to-r from-blue-500 to-cyan-600 flex items-center justify-center shadow-lg group-hover:scale-110 transition-transform duration-300">
                                        <i class="fas fa-car text-white text-2xl"></i>
                                    </div>
                                </div>
                                <div class="text-right">
                                    <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-blue-100 text-blue-800">
                                        <i class="fas fa-key mr-1"></i> Owned
                                    </span>
                                </div>
                            </div>
                            <div class="ml-0">
                                <p class="text-sm font-medium text-gray-500 mb-1">My Vehicles</p>
                                <p class="text-3xl font-bold text-gray-900 mb-2"><?php echo $vehicle_count; ?></p>
                                <div class="flex items-center text-sm text-blue-600">
                                    <i class="fas fa-car mr-1 animate-bounce"></i>
                                    <span class="font-medium"><?php echo $vehicle_count; ?> active vehicles</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Service History Card -->
                <div class="bg-white rounded-2xl shadow-lg border border-gray-100 overflow-hidden hover:shadow-xl transition-all duration-300 transform hover:-translate-y-1 group">
                    <div class="p-6 relative overflow-hidden">
                        <div class="absolute inset-0 bg-gradient-to-r from-green-500/5 to-emerald-500/5 opacity-0 group-hover:opacity-100 transition-opacity duration-300"></div>
                        <div class="relative z-10">
                            <div class="flex items-center justify-between mb-4">
                                <div class="flex-shrink-0">
                                    <div class="w-14 h-14 rounded-xl bg-gradient-to-r from-green-500 to-emerald-600 flex items-center justify-center shadow-lg group-hover:scale-110 transition-transform duration-300">
                                        <i class="fas fa-history text-white text-2xl"></i>
                                    </div>
                                </div>
                                <div class="text-right">
                                    <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-green-100 text-green-800">
                                        <i class="fas fa-clipboard-check mr-1"></i> Maintained
                                    </span>
                                </div>
                            </div>
                            <div class="ml-0">
                                <p class="text-sm font-medium text-gray-500 mb-1">Service Records</p>
                                <p class="text-3xl font-bold text-gray-900 mb-2"><?php echo $service_count; ?></p>
                                <div class="flex items-center text-sm text-green-600">
                                    <i class="fas fa-check-circle mr-1 animate-bounce"></i>
                                    <span class="font-medium"><?php echo $service_count; ?> completed services</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Next Service Card -->
                <div class="bg-white rounded-2xl shadow-lg border border-gray-100 overflow-hidden hover:shadow-xl transition-all duration-300 transform hover:-translate-y-1 group">
                    <div class="p-6 relative overflow-hidden">
                        <div class="absolute inset-0 bg-gradient-to-r from-yellow-500/5 to-orange-500/5 opacity-0 group-hover:opacity-100 transition-opacity duration-300"></div>
                        <div class="relative z-10">
                            <div class="flex items-center justify-between mb-4">
                                <div class="flex-shrink-0">
                                    <div class="w-14 h-14 rounded-xl bg-gradient-to-r from-yellow-500 to-orange-500 flex items-center justify-center shadow-lg group-hover:scale-110 transition-transform duration-300">
                                        <i class="fas fa-calendar text-white text-2xl"></i>
                                    </div>
                                </div>
                                <div class="text-right">
                                    <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-yellow-100 text-yellow-800">
                                        <i class="fas fa-clock mr-1"></i> Upcoming
                                    </span>
                                </div>
                            </div>
                            <div class="ml-0">
                                <p class="text-sm font-medium text-gray-500 mb-1">Next Service Due</p>
                                <p class="text-3xl font-bold text-gray-900 mb-2">30 days</p>
                                <div class="flex items-center text-sm text-yellow-600">
                                    <i class="fas fa-clock mr-1 animate-bounce"></i>
                                    <span class="font-medium">Scheduled maintenance</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

        <!-- Quick Actions Section -->
        <div class="bg-white rounded-xl shadow-sm border border-gray-100 mb-8">
            <div class="px-6 py-5 border-b border-gray-100">
                <h2 class="text-lg font-semibold text-gray-900">Quick Actions</h2>
                <p class="text-sm text-gray-500 mt-1">Manage your vehicles and services</p>
            </div>
            <div class="p-6">
                <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                    <a href="vehicles.php" class="group block p-4 rounded-lg border border-gray-200 hover:border-blue-300 hover:bg-blue-50 transition-all duration-200">
                        <div class="flex items-center">
                            <div class="flex-shrink-0">
                                <div class="w-10 h-10 rounded-lg bg-blue-100 flex items-center justify-center group-hover:bg-blue-200 transition-colors">
                                    <i class="fas fa-car text-blue-600"></i>
                                </div>
                            </div>
                            <div class="ml-4">
                                <h3 class="text-sm font-medium text-gray-900 group-hover:text-blue-700">Manage Vehicles</h3>
                                <p class="text-xs text-gray-500 mt-1">Add, edit, or remove your vehicles</p>
                            </div>
                        </div>
                    </a>
                                
                    <a href="service_history.php" class="group block p-4 rounded-lg border border-gray-200 hover:border-green-300 hover:bg-green-50 transition-all duration-200">
                        <div class="flex items-center">
                            <div class="flex-shrink-0">
                                <div class="w-10 h-10 rounded-lg bg-green-100 flex items-center justify-center group-hover:bg-green-200 transition-colors">
                                    <i class="fas fa-history text-green-600"></i>
                                </div>
                            </div>
                            <div class="ml-4">
                                <h3 class="text-sm font-medium text-gray-900 group-hover:text-green-700">Service History</h3>
                                <p class="text-xs text-gray-500 mt-1">View complete service records</p>
                            </div>
                        </div>
                    </a>
                </div>
            </div>
        </div>

        </div>
    </div>

    <!-- Enhanced Floating Action Button -->
    <div class="fixed bottom-6 right-6 z-50">
        <div class="flex flex-col items-end space-y-3">
            <button id="helpButton" class="bg-gray-600 hover:bg-gray-700 text-white w-12 h-12 rounded-full shadow-lg flex items-center justify-center transition-all duration-300 transform hover:scale-110 opacity-0 translate-y-2 animate-fadeIn">
                <i class="fas fa-question text-lg"></i>
            </button>
            <button id="floatingButton" class="bg-gradient-to-r from-blue-500 to-purple-600 hover:from-blue-600 hover:to-purple-700 text-white w-14 h-14 rounded-full shadow-xl flex items-center justify-center transition-all duration-300 transform hover:scale-110 hover:rotate-12 animate-pulse">
                <i class="fas fa-bolt text-xl"></i>
            </button>
        </div>
    </div>

    <script>
        // Animate buttons on load
        setTimeout(() => {
            const helpButton = document.getElementById('helpButton');
            if (helpButton) {
                helpButton.style.transition = 'all 0.5s ease';
                helpButton.style.opacity = '1';
                helpButton.style.transform = 'translateY(0)';
            }
        }, 1000);

        document.getElementById('floatingButton').addEventListener('click', function() {
            alert('⚡ Quick action menu activated!');
        });
        
        document.getElementById('helpButton').addEventListener('click', function() {
            alert('ℹ️ Help documentation would open here.');
        });
    </script>
    
    <style>
        @keyframes fadeIn {
            to { opacity: 1; transform: translateY(0); }
        }
        .animate-fadeIn {
            animation: fadeIn 0.5s ease forwards;
        }
    </style>

</body>
</html>

