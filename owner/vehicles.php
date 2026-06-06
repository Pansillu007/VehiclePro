<?php
session_start();
include("../config/db.php");

if (!isset($_SESSION['user_id']) || $_SESSION['role'] != 'owner') {
    header("Location: ../auth/login.php");
    exit();
}

$user_id = $_SESSION['user_id'];

/* ADD VEHICLE */
if (isset($_POST['add'])) {
    $reg  = $_POST['reg_no'];
    $model = $_POST['model'];
    $year = $_POST['year'];

    $conn->query("INSERT INTO vehicles (user_id, reg_no, model, year)
                  VALUES ($user_id, '$reg', '$model', $year)");
}

/* DELETE VEHICLE */
if (isset($_GET['delete'])) {
    $id = $_GET['delete'];
    $conn->query("DELETE FROM vehicles WHERE id=$id AND user_id=$user_id");
}

/* FETCH VEHICLES */
$result = $conn->query("SELECT * FROM vehicles WHERE user_id=$user_id");
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Vehicles</title>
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
            <div class="mb-8">
                <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between">
                    <div>
                        <h1 class="text-3xl font-bold text-gray-900 mb-2">My Vehicles</h1>
                        <p class="text-gray-600">Manage your vehicle fleet and registration information</p>
                    </div>
                    <div class="mt-4 sm:mt-0">
                        <button id="addVehicleBtn" class="btn-brand">
                            <i class="fas fa-plus mr-2"></i> Add Vehicle
                        </button>
                    </div>
                </div>
            </div>

            <!-- Add Vehicle Form (Hidden by default) -->
            <div id="addVehicleForm" class="bg-white rounded-xl shadow-sm border border-gray-100 mb-8 hidden transition-all duration-300">
                <div class="px-6 py-5 border-b border-gray-100">
                    <h2 class="text-lg font-semibold text-gray-900">Add New Vehicle</h2>
                    <p class="text-sm text-gray-500 mt-1">Enter your vehicle details below</p>
                </div>
                <div class="p-6">
                    <form method="POST" class="space-y-6">
                        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
                            <div>
                                <label class="block text-sm font-medium text-gray-700 mb-2">Registration Number</label>
                                <input type="text" name="reg_no" required 
                                       class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition"
                                       placeholder="e.g., ABC-123">
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700 mb-2">Model</label>
                                <input type="text" name="model" required 
                                       class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition"
                                       placeholder="e.g., Toyota Camry">
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700 mb-2">Year</label>
                                <input type="number" name="year" required min="1900" max="2030"
                                       class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition"
                                       placeholder="e.g., 2020">
                            </div>
                        </div>
                        <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3 pt-4 border-t border-gray-100">
                            <p class="text-sm text-gray-500">All fields are required for vehicle registration</p>
                            <div class="flex space-x-3">
                                <button type="button" id="cancelAddBtn" class="px-4 py-2 text-gray-700 bg-gray-100 rounded-lg hover:bg-gray-200 transition">
                                    Cancel
                                </button>
                                <button type="submit" name="add" class="btn-brand">
                                    <i class="fas fa-plus mr-2"></i> Add Vehicle
                                </button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>

    <!-- Vehicle List -->
    <div class="bg-white rounded-xl shadow-sm border border-gray-100 overflow-hidden">
        <div class="px-6 py-5 border-b border-gray-100 bg-gray-50">
            <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between">
                <h2 class="text-lg font-semibold text-gray-900">Vehicle Inventory</h2>
                <p class="text-sm text-gray-500 mt-1 sm:mt-0"><?php echo $result->num_rows; ?> vehicles registered</p>
            </div>
        </div>
        <div class="overflow-x-auto">
            <table class="min-w-full divide-y divide-gray-200">
                <thead class="bg-gray-50">
                    <tr>
                        <th class="px-6 py-4 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Registration</th>
                        <th class="px-6 py-4 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Model</th>
                        <th class="px-6 py-4 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Year</th>
                        <th class="px-6 py-4 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
                    </tr>
                </thead>
                <tbody class="bg-white divide-y divide-gray-200">
                    <?php if ($result->num_rows > 0): ?>
                        <?php while($row = $result->fetch_assoc()) { ?>
                        <tr class="hover:bg-gray-50 transition duration-150">
                            <td class="px-6 py-4 whitespace-nowrap">
                                <div class="flex items-center">
                                    <div class="flex-shrink-0 h-10 w-10">
                                        <div class="h-10 w-10 rounded-full bg-blue-100 flex items-center justify-center">
                                            <i class="fas fa-car text-blue-600"></i>
                                        </div>
                                    </div>
                                    <div class="ml-4">
                                        <div class="text-sm font-medium text-gray-900"><?php echo htmlspecialchars($row['reg_no']); ?></div>
                                    </div>
                                </div>
                            </td>
                            <td class="px-6 py-4 whitespace-nowrap">
                                <div class="text-sm text-gray-900"><?php echo htmlspecialchars($row['model']); ?></div>
                            </td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                                <?php echo $row['year']; ?>
                            </td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                                <div class="flex space-x-3">
                                    <a href="edit_vehicle.php?id=<?php echo $row['id']; ?>" 
                                       class="inline-flex items-center px-3 py-1 rounded-md text-blue-600 bg-blue-50 hover:bg-blue-100 transition duration-150">
                                        <i class="fas fa-edit mr-1 text-xs"></i> Edit
                                    </a>
                                    <a href="?delete=<?php echo $row['id']; ?>" 
                                       onclick="return confirm('Are you sure you want to delete this vehicle? This action cannot be undone.')" 
                                       class="inline-flex items-center px-3 py-1 rounded-md text-red-600 bg-red-50 hover:bg-red-100 transition duration-150">
                                        <i class="fas fa-trash mr-1 text-xs"></i> Delete
                                    </a>
                                </div>
                            </td>
                        </tr>
                        <?php } ?>
                    <?php else: ?>
                        <tr>
                            <td colspan="4" class="px-6 py-12 text-center">
                                <div class="flex flex-col items-center justify-center py-8">
                                    <div class="w-16 h-16 rounded-full bg-gray-100 flex items-center justify-center mb-4">
                                        <i class="fas fa-car text-gray-400 text-2xl"></i>
                                    </div>
                                    <h3 class="text-lg font-medium text-gray-900 mb-1">No vehicles registered</h3>
                                    <p class="text-gray-500 mb-4">Get started by adding your first vehicle</p>
                                    <button id="emptyStateAddBtn" class="btn-brand">
                                        <i class="fas fa-plus mr-2"></i> Add Your First Vehicle
                                    </button>
                                </div>
                            </td>
                        </tr>
                    <?php endif; ?>
                </tbody>
            </table>
        </div>
    </div>

        </div>
    </div>
        </div>
    </div>

    <script>
        // Toggle add vehicle form
        const addVehicleBtn = document.getElementById('addVehicleBtn');
        const addVehicleForm = document.getElementById('addVehicleForm');
        const cancelAddBtn = document.getElementById('cancelAddBtn');
        const emptyStateAddBtn = document.getElementById('emptyStateAddBtn');
        
        function showAddForm() {
            addVehicleForm.classList.remove('hidden');
            addVehicleForm.classList.add('block');
            addVehicleBtn.classList.add('hidden');
            // Scroll to form
            addVehicleForm.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
        }
        
        function hideAddForm() {
            addVehicleForm.classList.add('hidden');
            addVehicleForm.classList.remove('block');
            addVehicleBtn.classList.remove('hidden');
        }
        
        if (addVehicleBtn) {
            addVehicleBtn.addEventListener('click', showAddForm);
        }
        
        if (cancelAddBtn) {
            cancelAddBtn.addEventListener('click', hideAddForm);
        }
        
        if (emptyStateAddBtn) {
            emptyStateAddBtn.addEventListener('click', showAddForm);
        }
        
        // Auto-hide form after successful submission
        <?php if (isset($_POST['add'])): ?>
            setTimeout(() => {
                hideAddForm();
            }, 1000);
        <?php endif; ?>
    </script>
</body>
</html>

