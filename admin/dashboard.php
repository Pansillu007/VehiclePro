<?php
session_start();
if (!isset($_SESSION['user_id']) || $_SESSION['role'] != 'admin') {
    header("Location: ../auth/login.php");
    exit();
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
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
<body class="bg-gradient-to-br from-slate-50 via-blue-50 to-indigo-100 min-h-screen">
    <?php include('../partials/navbar.php'); ?>
    
    <!-- Animated background elements -->
    <div class="fixed inset-0 overflow-hidden pointer-events-none -z-10">
        <div class="absolute top-1/4 left-1/4 w-64 h-64 bg-blue-200 rounded-full mix-blend-multiply filter blur-xl opacity-20 animate-blob"></div>
        <div class="absolute top-1/3 right-1/4 w-64 h-64 bg-purple-200 rounded-full mix-blend-multiply filter blur-xl opacity-20 animate-blob animation-delay-2000"></div>
        <div class="absolute bottom-1/4 left-1/3 w-64 h-64 bg-indigo-200 rounded-full mix-blend-multiply filter blur-xl opacity-20 animate-blob animation-delay-4000"></div>
    </div>

    <div class="max-w-7xl mx-auto py-6 sm:px-6 lg:px-8">
        <div class="px-4 py-6 sm:px-0">
            <div class="mb-8 animate-fadeIn">
                <div class="flex items-center justify-between flex-wrap gap-4">
                    <div>
                        <div class="flex items-center mb-2">
                            <div class="w-12 h-12 rounded-xl bg-gradient-to-r from-blue-500 to-purple-600 flex items-center justify-center mr-4 shadow-lg">
                                <i class="fas fa-chart-line text-white text-xl"></i>
                            </div>
                            <h1 class="text-3xl font-bold text-gray-900">Admin Dashboard</h1>
                        </div>
                        <p class="text-gray-600 ml-16">Welcome back, <?php echo htmlspecialchars($_SESSION['name']); ?>! Here's what's happening with your system today.</p>
                    </div>
                    <div class="flex items-center space-x-3">
                        <div class="px-3 py-1 bg-green-100 text-green-800 rounded-full text-sm font-medium flex items-center">
                            <div class="w-2 h-2 bg-green-500 rounded-full mr-2 animate-pulse"></div>
                            System Online
                        </div>
                        <div class="text-sm text-gray-500 bg-white px-3 py-1 rounded-lg shadow-sm">
                            <?php echo date('M d, Y'); ?>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Stats Grid -->
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
                <!-- Users Card -->
                <div class="bg-white rounded-2xl shadow-lg border border-gray-100 overflow-hidden hover:shadow-xl transition-all duration-300 transform hover:-translate-y-1 group">
                    <div class="p-6 relative overflow-hidden">
                        <div class="absolute inset-0 bg-gradient-to-r from-blue-500/5 to-purple-500/5 opacity-0 group-hover:opacity-100 transition-opacity duration-300"></div>
                        <div class="relative z-10">
                            <div class="flex items-center justify-between mb-4">
                                <div class="flex-shrink-0">
                                    <div class="w-14 h-14 rounded-xl bg-gradient-to-r from-blue-500 to-blue-600 flex items-center justify-center shadow-lg group-hover:scale-110 transition-transform duration-300">
                                        <i class="fas fa-users text-white text-2xl"></i>
                                    </div>
                                </div>
                                <div class="text-right">
                                    <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-blue-100 text-blue-800">
                                        <i class="fas fa-chart-line mr-1"></i> Growing
                                    </span>
                                </div>
                            </div>
                            <div class="ml-0">
                                <p class="text-sm font-medium text-gray-500 mb-1">Total Users</p>
                                <p class="text-3xl font-bold text-gray-900 mb-2">128</p>
                                <div class="flex items-center text-sm text-green-600">
                                    <i class="fas fa-arrow-up mr-1 animate-bounce"></i>
                                    <span class="font-medium">12% increase</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Vehicles Card -->
                <div class="bg-white rounded-2xl shadow-lg border border-gray-100 overflow-hidden hover:shadow-xl transition-all duration-300 transform hover:-translate-y-1 group">
                    <div class="p-6 relative overflow-hidden">
                        <div class="absolute inset-0 bg-gradient-to-r from-green-500/5 to-emerald-500/5 opacity-0 group-hover:opacity-100 transition-opacity duration-300"></div>
                        <div class="relative z-10">
                            <div class="flex items-center justify-between mb-4">
                                <div class="flex-shrink-0">
                                    <div class="w-14 h-14 rounded-xl bg-gradient-to-r from-green-500 to-emerald-600 flex items-center justify-center shadow-lg group-hover:scale-110 transition-transform duration-300">
                                        <i class="fas fa-car text-white text-2xl"></i>
                                    </div>
                                </div>
                                <div class="text-right">
                                    <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-green-100 text-green-800">
                                        <i class="fas fa-tachometer-alt mr-1"></i> Active
                                    </span>
                                </div>
                            </div>
                            <div class="ml-0">
                                <p class="text-sm font-medium text-gray-500 mb-1">Vehicles</p>
                                <p class="text-3xl font-bold text-gray-900 mb-2">256</p>
                                <div class="flex items-center text-sm text-green-600">
                                    <i class="fas fa-arrow-up mr-1 animate-bounce"></i>
                                    <span class="font-medium">8% growth</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Service Records Card -->
                <div class="bg-white rounded-2xl shadow-lg border border-gray-100 overflow-hidden hover:shadow-xl transition-all duration-300 transform hover:-translate-y-1 group">
                    <div class="p-6 relative overflow-hidden">
                        <div class="absolute inset-0 bg-gradient-to-r from-yellow-500/5 to-orange-500/5 opacity-0 group-hover:opacity-100 transition-opacity duration-300"></div>
                        <div class="relative z-10">
                            <div class="flex items-center justify-between mb-4">
                                <div class="flex-shrink-0">
                                    <div class="w-14 h-14 rounded-xl bg-gradient-to-r from-yellow-500 to-orange-500 flex items-center justify-center shadow-lg group-hover:scale-110 transition-transform duration-300">
                                        <i class="fas fa-wrench text-white text-2xl"></i>
                                    </div>
                                </div>
                                <div class="text-right">
                                    <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-yellow-100 text-yellow-800">
                                        <i class="fas fa-clipboard-list mr-1"></i> Completed
                                    </span>
                                </div>
                            </div>
                            <div class="ml-0">
                                <p class="text-sm font-medium text-gray-500 mb-1">Service Records</p>
                                <p class="text-3xl font-bold text-gray-900 mb-2">512</p>
                                <div class="flex items-center text-sm text-green-600">
                                    <i class="fas fa-arrow-up mr-1 animate-bounce"></i>
                                    <span class="font-medium">15% surge</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Active Services Card -->
                <div class="bg-white rounded-2xl shadow-lg border border-gray-100 overflow-hidden hover:shadow-xl transition-all duration-300 transform hover:-translate-y-1 group">
                    <div class="p-6 relative overflow-hidden">
                        <div class="absolute inset-0 bg-gradient-to-r from-purple-500/5 to-pink-500/5 opacity-0 group-hover:opacity-100 transition-opacity duration-300"></div>
                        <div class="relative z-10">
                            <div class="flex items-center justify-between mb-4">
                                <div class="flex-shrink-0">
                                    <div class="w-14 h-14 rounded-xl bg-gradient-to-r from-purple-500 to-pink-500 flex items-center justify-center shadow-lg group-hover:scale-110 transition-transform duration-300">
                                        <i class="fas fa-tools text-white text-2xl"></i>
                                    </div>
                                </div>
                                <div class="text-right">
                                    <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-purple-100 text-purple-800">
                                        <i class="fas fa-bolt mr-1"></i> Live
                                    </span>
                                </div>
                            </div>
                            <div class="ml-0">
                                <p class="text-sm font-medium text-gray-500 mb-1">Active Today</p>
                                <p class="text-3xl font-bold text-gray-900 mb-2">24</p>
                                <div class="flex items-center text-sm text-green-600">
                                    <i class="fas fa-arrow-up mr-1 animate-bounce"></i>
                                    <span class="font-medium">5% today</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

        <!-- Quick Actions Section -->
        <div class="bg-white rounded-2xl shadow-lg border border-gray-100 mb-8 overflow-hidden">
            <div class="px-6 py-5 border-b border-gray-100 bg-gradient-to-r from-gray-50 to-gray-100">
                <div class="flex items-center mb-1">
                    <div class="w-8 h-8 rounded-lg bg-gradient-to-r from-indigo-500 to-purple-600 flex items-center justify-center mr-3">
                        <i class="fas fa-bolt text-white text-sm"></i>
                    </div>
                    <h2 class="text-lg font-semibold text-gray-900">Quick Actions</h2>
                </div>
                <p class="text-sm text-gray-500 ml-11">Frequently accessed sections for efficient management</p>
            </div>
            <div class="p-6">
                <div class="grid grid-cols-1 sm:grid-cols-3 gap-5">
                    <a href="users.php" class="group block p-5 rounded-xl border border-gray-200 hover:border-blue-300 hover:bg-blue-50/50 transition-all duration-300 transform hover:-translate-y-1 hover:shadow-md">
                        <div class="flex items-start">
                            <div class="flex-shrink-0 relative">
                                <div class="w-12 h-12 rounded-xl bg-gradient-to-r from-blue-500 to-blue-600 flex items-center justify-center group-hover:scale-110 transition-transform duration-300 shadow-md">
                                    <i class="fas fa-users text-white text-lg"></i>
                                </div>
                                <div class="absolute -top-1 -right-1 w-5 h-5 bg-green-500 rounded-full border-2 border-white flex items-center justify-center animate-pulse">
                                    <i class="fas fa-arrow-right text-white text-xs"></i>
                                </div>
                            </div>
                            <div class="ml-4 flex-1">
                                <h3 class="text-base font-semibold text-gray-900 group-hover:text-blue-700 transition-colors">Manage Users</h3>
                                <p class="text-sm text-gray-500 mt-1 leading-relaxed">View and manage all registered users in the system</p>
                                <div class="mt-3 flex items-center text-xs text-blue-600 font-medium">
                                    <span>Access user database</span>
                                    <i class="fas fa-arrow-right ml-1 transform group-hover:translate-x-1 transition-transform"></i>
                                </div>
                            </div>
                        </div>
                    </a>
                                
                    <a href="vehicles.php" class="group block p-5 rounded-xl border border-gray-200 hover:border-green-300 hover:bg-green-50/50 transition-all duration-300 transform hover:-translate-y-1 hover:shadow-md">
                        <div class="flex items-start">
                            <div class="flex-shrink-0 relative">
                                <div class="w-12 h-12 rounded-xl bg-gradient-to-r from-green-500 to-emerald-600 flex items-center justify-center group-hover:scale-110 transition-transform duration-300 shadow-md">
                                    <i class="fas fa-car text-white text-lg"></i>
                                </div>
                                <div class="absolute -top-1 -right-1 w-5 h-5 bg-green-500 rounded-full border-2 border-white flex items-center justify-center animate-pulse">
                                    <i class="fas fa-arrow-right text-white text-xs"></i>
                                </div>
                            </div>
                            <div class="ml-4 flex-1">
                                <h3 class="text-base font-semibold text-gray-900 group-hover:text-green-700 transition-colors">View Vehicles</h3>
                                <p class="text-sm text-gray-500 mt-1 leading-relaxed">Browse and monitor all registered vehicles</p>
                                <div class="mt-3 flex items-center text-xs text-green-600 font-medium">
                                    <span>Check vehicle registry</span>
                                    <i class="fas fa-arrow-right ml-1 transform group-hover:translate-x-1 transition-transform"></i>
                                </div>
                            </div>
                        </div>
                    </a>
                                
                    <a href="records.php" class="group block p-5 rounded-xl border border-gray-200 hover:border-yellow-300 hover:bg-yellow-50/50 transition-all duration-300 transform hover:-translate-y-1 hover:shadow-md">
                        <div class="flex items-start">
                            <div class="flex-shrink-0 relative">
                                <div class="w-12 h-12 rounded-xl bg-gradient-to-r from-yellow-500 to-orange-500 flex items-center justify-center group-hover:scale-110 transition-transform duration-300 shadow-md">
                                    <i class="fas fa-history text-white text-lg"></i>
                                </div>
                                <div class="absolute -top-1 -right-1 w-5 h-5 bg-green-500 rounded-full border-2 border-white flex items-center justify-center animate-pulse">
                                    <i class="fas fa-arrow-right text-white text-xs"></i>
                                </div>
                            </div>
                            <div class="ml-4 flex-1">
                                <h3 class="text-base font-semibold text-gray-900 group-hover:text-yellow-700 transition-colors">Service Records</h3>
                                <p class="text-sm text-gray-500 mt-1 leading-relaxed">View complete service history and maintenance logs</p>
                                <div class="mt-3 flex items-center text-xs text-yellow-600 font-medium">
                                    <span>Review service logs</span>
                                    <i class="fas fa-arrow-right ml-1 transform group-hover:translate-x-1 transition-transform"></i>
                                </div>
                            </div>
                        </div>
                    </a>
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
            
            <!-- Notification Button -->
            <button id="notificationButton" class="bg-gradient-to-r from-green-500 to-teal-500 hover:from-green-600 hover:to-teal-600 text-white w-14 h-14 rounded-2xl shadow-xl flex items-center justify-center transition-all duration-300 transform hover:scale-110 opacity-0 translate-y-2 animate-fadeIn hover:shadow-2xl relative">
                <i class="fas fa-bell text-xl"></i>
                <span class="absolute -top-1 -right-1 w-5 h-5 bg-red-500 rounded-full flex items-center justify-center text-xs text-white font-bold animate-pulse">3</span>
            </button>
            
            <!-- Main Action Button -->
            <button id="floatingButton" class="bg-gradient-to-r from-blue-600 via-purple-600 to-pink-500 hover:from-blue-700 hover:via-purple-700 hover:to-pink-600 text-white w-16 h-16 rounded-2xl shadow-2xl flex items-center justify-center transition-all duration-300 transform hover:scale-110 hover:rotate-12 animate-pulse hover:shadow-2xl relative overflow-hidden">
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
            const notificationButton = document.getElementById('notificationButton');
            if (notificationButton) {
                notificationButton.style.transition = 'all 0.5s cubic-bezier(0.34, 1.56, 0.64, 1)';
                notificationButton.style.opacity = '1';
                notificationButton.style.transform = 'translateY(0)';
            }
        }, 1200);
        
        setTimeout(() => {
            const floatingButton = document.getElementById('floatingButton');
            if (floatingButton) {
                floatingButton.style.transition = 'all 0.5s cubic-bezier(0.34, 1.56, 0.64, 1)';
                floatingButton.style.opacity = '1';
                floatingButton.style.transform = 'translateY(0)';
            }
        }, 1600);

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
        
        document.getElementById('notificationButton').addEventListener('click', function() {
            // Add shake effect
            this.classList.add('animate-pulse');
            setTimeout(() => this.classList.remove('animate-pulse'), 1000);
            alert('🔔 You have 3 unread notifications!');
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

