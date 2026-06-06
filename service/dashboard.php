<?php
session_start();
if (!isset($_SESSION['user_id']) || $_SESSION['role'] != 'service') {
    header("Location: ../auth/login.php");
    exit();
}

include("../config/db.php");

// Get service records count
$record_count = $conn->query("SELECT COUNT(*) as count FROM service_records")->fetch_assoc()['count'];

// Get vehicles count that need service (using a reasonable approximation)
$vehicle_count = $conn->query("SELECT COUNT(*) as count FROM vehicles")->fetch_assoc()['count'];

// Get recent service records (last 7 days as a proxy for "today's appointments") using service_date
$seven_days_ago = date('Y-m-d', strtotime('-7 days'));
$recent_count = $conn->query("SELECT COUNT(*) as count FROM service_records WHERE service_date >= '$seven_days_ago' OR service_date IS NULL")->fetch_assoc()['count'];
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Service Center Dashboard</title>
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
<body class="bg-gradient-to-br from-blue-50 via-white to-indigo-50 min-h-screen">
    <?php include('../partials/navbar.php'); ?>
        
    <!-- Animated background elements -->
    <div class="fixed inset-0 overflow-hidden pointer-events-none -z-10">
        <div class="absolute top-1/4 left-1/4 w-64 h-64 bg-blue-200 rounded-full mix-blend-multiply filter blur-xl opacity-20 animate-blob"></div>
        <div class="absolute top-1/3 right-1/4 w-64 h-64 bg-indigo-200 rounded-full mix-blend-multiply filter blur-xl opacity-20 animate-blob animation-delay-2000"></div>
        <div class="absolute bottom-1/4 left-1/3 w-64 h-64 bg-blue-300 rounded-full mix-blend-multiply filter blur-xl opacity-20 animate-blob animation-delay-4000"></div>
    </div>

    <div class="max-w-7xl mx-auto py-6 sm:px-6 lg:px-8">
        <div class="px-4 py-6 sm:px-0">
            <div class="mb-8 animate-fadeIn">
                <div class="flex items-center justify-between flex-wrap gap-4">
                    <div>
                        <div class="flex items-center mb-2">
                            <div class="w-12 h-12 rounded-xl bg-gradient-to-r from-blue-500 to-indigo-600 flex items-center justify-center mr-4 shadow-lg">
                                <i class="fas fa-wrench text-white text-xl"></i>
                            </div>
                            <h1 class="text-3xl font-bold text-gray-900">Service Center Dashboard</h1>
                        </div>
                        <p class="text-gray-600 ml-16">Welcome back, <?php echo htmlspecialchars($_SESSION['name']); ?>! Manage service records and track customer vehicles</p>
                    </div>
                    <div class="flex items-center space-x-3">
                        <div class="px-3 py-1 bg-green-100 text-green-800 rounded-full text-sm font-medium flex items-center">
                            <div class="w-2 h-2 bg-green-500 rounded-full mr-2 animate-pulse"></div>
                            <?php echo $recent_count; ?> Recent Services
                        </div>
                        <div class="text-sm text-gray-500 bg-white px-3 py-1 rounded-lg shadow-sm">
                            <?php echo date('M d, Y'); ?>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Stats Grid -->
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6 mb-8">
                <!-- Service Records Card -->
                <div class="bg-white rounded-2xl shadow-lg border border-gray-100 overflow-hidden hover:shadow-xl transition-all duration-300 transform hover:-translate-y-1 group">
                    <div class="p-6 relative overflow-hidden">
                        <div class="absolute inset-0 bg-gradient-to-r from-blue-500/5 to-cyan-500/5 opacity-0 group-hover:opacity-100 transition-opacity duration-300"></div>
                        <div class="relative z-10">
                            <div class="flex items-center justify-between mb-4">
                                <div class="flex-shrink-0">
                                    <div class="w-14 h-14 rounded-xl bg-gradient-to-r from-blue-500 to-cyan-600 flex items-center justify-center shadow-lg group-hover:scale-110 transition-transform duration-300">
                                        <i class="fas fa-wrench text-white text-2xl"></i>
                                    </div>
                                </div>
                                <div class="text-right">
                                    <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-blue-100 text-blue-800">
                                        <i class="fas fa-file-alt mr-1"></i> Completed
                                    </span>
                                </div>
                            </div>
                            <div class="ml-0">
                                <p class="text-sm font-medium text-gray-500 mb-1">Service Records</p>
                                <p class="text-3xl font-bold text-gray-900 mb-2"><?php echo $record_count; ?></p>
                                <div class="flex items-center text-sm text-blue-600">
                                    <i class="fas fa-file-alt mr-1 animate-bounce"></i>
                                    <span class="font-medium">Total service records</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Vehicles Serviced Card -->
                <div class="bg-white rounded-2xl shadow-lg border border-gray-100 overflow-hidden hover:shadow-xl transition-all duration-300 transform hover:-translate-y-1 group">
                    <div class="p-6 relative overflow-hidden">
                        <div class="absolute inset-0 bg-gradient-to-r from-indigo-500/5 to-blue-500/5 opacity-0 group-hover:opacity-100 transition-opacity duration-300"></div>
                        <div class="relative z-10">
                            <div class="flex items-center justify-between mb-4">
                                <div class="flex-shrink-0">
                                    <div class="w-14 h-14 rounded-xl bg-gradient-to-r from-indigo-500 to-blue-600 flex items-center justify-center shadow-lg group-hover:scale-110 transition-transform duration-300">
                                        <i class="fas fa-car text-white text-2xl"></i>
                                    </div>
                                </div>
                                <div class="text-right">
                                    <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-indigo-100 text-indigo-800">
                                        <i class="fas fa-tools mr-1"></i> Serviced
                                    </span>
                                </div>
                            </div>
                            <div class="ml-0">
                                <p class="text-sm font-medium text-gray-500 mb-1">Vehicles Serviced</p>
                                <p class="text-3xl font-bold text-gray-900 mb-2"><?php echo $vehicle_count; ?></p>
                                <div class="flex items-center text-sm text-indigo-600">
                                    <i class="fas fa-tools mr-1 animate-bounce"></i>
                                    <span class="font-medium">Unique vehicles serviced</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Recent Services Card -->
                <div class="bg-white rounded-2xl shadow-lg border border-gray-100 overflow-hidden hover:shadow-xl transition-all duration-300 transform hover:-translate-y-1 group">
                    <div class="p-6 relative overflow-hidden">
                        <div class="absolute inset-0 bg-gradient-to-r from-cyan-500/5 to-blue-500/5 opacity-0 group-hover:opacity-100 transition-opacity duration-300"></div>
                        <div class="relative z-10">
                            <div class="flex items-center justify-between mb-4">
                                <div class="flex-shrink-0">
                                    <div class="w-14 h-14 rounded-xl bg-gradient-to-r from-cyan-500 to-blue-500 flex items-center justify-center shadow-lg group-hover:scale-110 transition-transform duration-300">
                                        <i class="fas fa-calendar-day text-white text-2xl"></i>
                                    </div>
                                </div>
                                <div class="text-right">
                                    <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-cyan-100 text-cyan-800">
                                        <i class="fas fa-clock mr-1"></i> Recent
                                    </span>
                                </div>
                            </div>
                            <div class="ml-0">
                                <p class="text-sm font-medium text-gray-500 mb-1">Recent Services</p>
                                <p class="text-3xl font-bold text-gray-900 mb-2"><?php echo $recent_count; ?></p>
                                <div class="flex items-center text-sm text-cyan-600">
                                    <i class="fas fa-clock mr-1 animate-bounce"></i>
                                    <span class="font-medium">Last 7 days activity</span>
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
                    <a href="add_record.php" class="group block p-4 rounded-lg border border-gray-200 hover:border-blue-300 hover:bg-blue-50 transition-all duration-200">
                        <div class="flex items-center">
                            <div class="flex-shrink-0">
                                <div class="w-10 h-10 rounded-lg bg-blue-100 flex items-center justify-center group-hover:bg-blue-200 transition-colors">
                                    <i class="fas fa-car text-blue-600"></i>
                                </div>
                            </div>
                            <div class="ml-4">
                                <h3 class="text-sm font-medium text-gray-900 group-hover:text-blue-700">Add Records</h3>
                                <p class="text-xs text-gray-500 mt-1">Add service info records</p>
                            </div>
                        </div>
                    </a>
                        </div>
                    </a>
                </div>
            </div>
        </div>

        </div>
        

        </div>
    </div>

    <!-- Enhanced Floating Action Buttons -->
    <div class="fixed bottom-6 right-6 z-50">
        <div class="flex flex-col items-end space-y-4">
            <!-- Help Button -->
            <button id="helpButton" class="bg-white hover:bg-gray-50 text-gray-700 w-14 h-14 rounded-2xl shadow-xl flex items-center justify-center transition-all duration-300 transform hover:scale-110 opacity-0 translate-y-2 animate-fadeIn border-2 border-gray-100 hover:border-gray-300 hover:shadow-2xl">
                <i class="fas fa-question text-xl"></i>
            </button>
            
            <!-- Main Action Button -->
            <button id="floatingButton" class="bg-gradient-to-r from-blue-600 via-indigo-600 to-blue-700 hover:from-blue-700 hover:via-indigo-700 hover:to-blue-800 text-white w-16 h-16 rounded-2xl shadow-2xl flex items-center justify-center transition-all duration-300 transform hover:scale-110 hover:rotate-12 animate-pulse hover:shadow-2xl relative overflow-hidden">
                <div class="absolute inset-0 bg-white opacity-20 rounded-2xl animate-ping"></div>
                <i class="fas fa-rocket text-2xl relative z-10"></i>
            </button>
        </div>
    </div>

    <script>
        // Animate buttons on load with staggered timing
        setTimeout(() => {
            const helpButton = document.getElementById('helpButton');
            if (helpButton) {
                helpButton.style.transition = 'all 0.5s cubic-bezier(0.34, 1.56, 0.64, 1)';
                helpButton.style.opacity = '1';
                helpButton.style.transform = 'translateY(0)';
            }
        }, 800);
        
        setTimeout(() => {
            const floatingButton = document.getElementById('floatingButton');
            if (floatingButton) {
                floatingButton.style.transition = 'all 0.5s cubic-bezier(0.34, 1.56, 0.64, 1)';
                floatingButton.style.opacity = '1';
                floatingButton.style.transform = 'translateY(0)';
            }
        }, 1200);

        document.getElementById('floatingButton').addEventListener('click', function() {
            // Add ripple effect
            const ripple = document.createElement('div');
            ripple.className = 'absolute inset-0 bg-white opacity-30 rounded-2xl animate-ping';
            this.appendChild(ripple);
            setTimeout(() => ripple.remove(), 1000);
            
            alert('🚀 Quick action menu activated!');
        });
        
        document.getElementById('helpButton').addEventListener('click', function() {
            // Add bounce effect
            this.classList.add('animate-bounce');
            setTimeout(() => this.classList.remove('animate-bounce'), 1000);
            alert('ℹ️ Help documentation would open here.');
        });
    </script>
    
    <style>
        @keyframes fadeIn {
            to { opacity: 1; transform: translateY(0); }
        }
        @keyframes blob {
            0% { transform: translate(0px, 0px) scale(1); }
            33% { transform: translate(30px, -50px) scale(1.1); }
            66% { transform: translate(-20px, 20px) scale(0.9); }
            100% { transform: translate(0px, 0px) scale(1); }
        }
        @keyframes bounce {
            0%, 20%, 50%, 80%, 100% { transform: translateY(0); }
            40% { transform: translateY(-5px); }
            60% { transform: translateY(-3px); }
        }
        .animate-fadeIn {
            animation: fadeIn 0.8s ease-out forwards;
        }
        .animate-blob {
            animation: blob 7s infinite;
        }
        .animation-delay-2000 {
            animation-delay: 2s;
        }
        .animation-delay-4000 {
            animation-delay: 4s;
        }
        .animate-bounce {
            animation: bounce 2s infinite;
        }
    </style>

</body>
</html>

