<?php
$role = $_SESSION['role'] ?? '';
$user_name = $_SESSION['name'] ?? 'User';
?>

<nav class="bg-white shadow-md">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between h-16">
            <div class="flex items-center">
                <!-- Logo -->
                <div class="flex-shrink-0 flex items-center">
                    <div class="logo mr-3">VST</div>
                    <span class="text-xl font-bold text-gray-800 hidden md:block">Vehicle Service Tracker</span>
                </div>
                
                <!-- Navigation Links -->
                <div class="hidden md:ml-6 md:flex md:space-x-8">
                    <?php if ($role == 'admin'): ?>
                        <a href="../admin/dashboard.php" class="text-gray-900 inline-flex items-center px-1 pt-1 border-b-2 border-indigo-500 text-sm font-medium">
                            Dashboard
                        </a>
                        <a href="../admin/users.php" class="text-gray-500 hover:text-gray-700 inline-flex items-center px-1 pt-1 border-b-2 border-transparent text-sm font-medium hover:border-gray-300">
                            Users
                        </a>
                        <a href="../admin/vehicles.php" class="text-gray-500 hover:text-gray-700 inline-flex items-center px-1 pt-1 border-b-2 border-transparent text-sm font-medium hover:border-gray-300">
                            Vehicles
                        </a>
                        <a href="../admin/records.php" class="text-gray-500 hover:text-gray-700 inline-flex items-center px-1 pt-1 border-b-2 border-transparent text-sm font-medium hover:border-gray-300">
                            Records
                        </a>
                    <?php elseif ($role == 'owner'): ?>
                        <a href="../owner/dashboard.php" class="text-gray-900 inline-flex items-center px-1 pt-1 border-b-2 border-indigo-500 text-sm font-medium">
                            Dashboard
                        </a>
                    <?php elseif ($role == 'service'): ?>
                        <a href="../service/dashboard.php" class="text-gray-900 inline-flex items-center px-1 pt-1 border-b-2 border-indigo-500 text-sm font-medium">
                            Dashboard
                        </a>
                    <?php endif; ?>
                </div>
            </div>
            
            <!-- User Menu -->
            <div class="flex items-center">
                <div class="hidden md:flex items-center space-x-4">
                    <span class="text-gray-700 text-sm">Welcome, <?php echo htmlspecialchars($user_name); ?></span>
                    <a href="../auth/logout.php" class="text-red-600 hover:text-red-800 text-sm font-medium">
                        Logout
                    </a>
                </div>
                
                <!-- Mobile menu button -->
                <div class="md:hidden flex items-center">
                    <button id="mobile-menu-button" type="button" class="inline-flex items-center justify-center p-2 rounded-md text-gray-400 hover:text-gray-500 hover:bg-gray-100 focus:outline-none focus:ring-2 focus:ring-inset focus:ring-indigo-500">
                        <svg class="h-6 w-6" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentblueColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16" />
                        </svg>
                    </button>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Mobile menu -->
    <div id="mobile-menu" class="md:hidden hidden">
        <div class="pt-2 pb-3 space-y-1">
            <?php if ($role == 'admin'): ?>
                <a href="../admin/dashboard.php" class="bg-indigo-50 border-indigo-500 text-indigo-700 block pl-3 pr-4 py-2 border-l-4 text-base font-medium">Dashboard</a>
                <a href="../admin/users.php" class="border-transparent text-gray-500 hover:bg-gray-50 hover:border-gray-300 hover:text-gray-700 block pl-3 pr-4 py-2 border-l-4 text-base font-medium">Users</a>
                <a href="../admin/vehicles.php" class="border-transparent text-gray-500 hover:bg-gray-50 hover:border-gray-300 hover:text-gray-700 block pl-3 pr-4 py-2 border-l-4 text-base font-medium">Vehicles</a>
                <a href="../admin/records.php" class="border-transparent text-gray-500 hover:bg-gray-50 hover:border-gray-300 hover:text-gray-700 block pl-3 pr-4 py-2 border-l-4 text-base font-medium">Records</a>
            <?php elseif ($role == 'owner'): ?>
                <a href="../owner/dashboard.php" class="bg-indigo-50 border-indigo-500 text-indigo-700 block pl-3 pr-4 py-2 border-l-4 text-base font-medium">Dashboard</a>
                <a href="../owner/vehicles.php" class="border-transparent text-gray-500 hover:bg-gray-50 hover:border-gray-300 hover:text-gray-700 block pl-3 pr-4 py-2 border-l-4 text-base font-medium">My Vehicles</a>
                <a href="../owner/service_history.php" class="border-transparent text-gray-500 hover:bg-gray-50 hover:border-gray-300 hover:text-gray-700 block pl-3 pr-4 py-2 border-l-4 text-base font-medium">Service History</a>
            <?php elseif ($role == 'service'): ?>
                <a href="../service/dashboard.php" class="bg-indigo-50 border-indigo-500 text-indigo-700 block pl-3 pr-4 py-2 border-l-4 text-base font-medium">Dashboard</a>
                <a href="../service/add_record.php" class="border-transparent text-gray-500 hover:bg-gray-50 hover:border-gray-300 hover:text-gray-700 block pl-3 pr-4 py-2 border-l-4 text-base font-medium">Add Record</a>
            <?php endif; ?>
        </div>
        <div class="pt-4 pb-3 border-t border-gray-200">
            <div class="flex items-center px-4">
                <div class="flex-shrink-0">
                    <span class="text-gray-700 text-sm">Welcome, <?php echo htmlspecialchars($user_name); ?></span>
                </div>
            </div>
            <div class="mt-3 space-y-1">
                <a href="../auth/logout.php" class="block px-4 py-2 text-base font-medium text-red-600 hover:text-red-800">Logout</a>
            </div>
        </div>
    </div>
</nav>

<script>
document.addEventListener('DOMContentLoaded', function() {
    const mobileMenuButton = document.getElementById('mobile-menu-button');
    const mobileMenu = document.getElementById('mobile-menu');
    
    if (mobileMenuButton && mobileMenu) {
        mobileMenuButton.addEventListener('click', function() {
            mobileMenu.classList.toggle('hidden');
        });
    }
});
</script>

