<?php
session_start();
include("../config/db.php");

$error = "";

if (isset($_POST['login'])) {
    $email = $_POST['email'];
    $pass  = $_POST['password'];

    // Use prepared statement to prevent SQL injection
    $stmt = $conn->prepare("SELECT * FROM users WHERE email = ? AND role = 'admin'");
    $stmt->bind_param("s", $email);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows == 1) {
        $user = $result->fetch_assoc();

        if (password_verify($pass, $user['password'])) {
            $_SESSION['user_id'] = $user['id'];
            $_SESSION['role']    = $user['role'];
            $_SESSION['name']    = $user['name'];

            header("Location: ../admin/dashboard.php");
            exit();
        } else {
            $error = "Wrong password!";
        }
    } else {
        $error = "Admin user not found!";
    }
    $stmt->close();
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login</title>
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
<body class="bg-gradient-to-br from-red-50 via-white to-orange-50 min-h-screen flex flex-col">
    <!-- Enhanced header for auth pages -->
    <header class="bg-white shadow-sm py-4 mb-8">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 flex items-center justify-between">
            <div class="flex items-center">
                <div class="logo mr-3">VST</div>
                <h1 class="text-xl font-bold text-gray-800">Vehicle Service Tracker</h1>
            </div>
            <div class="hidden md:block">
                <p class="text-sm text-gray-500">Admin Portal</p>
            </div>
        </div>
    </header>

    <div class="flex-grow flex items-center justify-center px-4 py-12">
        <div class="w-full max-w-md">
            <div class="bg-white rounded-2xl shadow-xl border border-gray-100 overflow-hidden">
                <!-- Header section -->
                <div class="bg-gradient-to-r from-red-600 to-orange-700 px-8 py-10 text-center">
                    <div class="w-16 h-16 bg-white bg-opacity-20 rounded-full flex items-center justify-center mx-auto mb-4">
                        <i class="fas fa-user-shield text-white text-2xl"></i>
                    </div>
                    <h2 class="text-2xl font-bold text-white mb-2">Admin Portal</h2>
                    <p class="text-red-100">Sign in to access administrative controls</p>
                </div>
                
                <!-- Form section -->
                <div class="px-8 py-10">
                    <?php if($error) { ?>
                        <div class="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded-lg mb-6 flex items-center">
                            <i class="fas fa-exclamation-circle mr-2"></i>
                            <?php echo htmlspecialchars($error); ?>
                        </div>
                    <?php } ?>

                    <form method="POST" class="space-y-6">
                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-2">Admin Email</label>
                            <div class="relative">
                                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                    <i class="fas fa-envelope text-gray-400"></i>
                                </div>
                                <input type="email" name="email" required 
                                       class="w-full pl-10 pr-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent transition"
                                       placeholder="admin@company.com">
                            </div>
                        </div>
                        
                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-2">Admin Password</label>
                            <div class="relative">
                                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                    <i class="fas fa-lock text-gray-400"></i>
                                </div>
                                <input type="password" name="password" required 
                                       class="w-full pl-10 pr-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent transition"
                                       placeholder="••••••••">
                            </div>
                        </div>
                        
                        <div class="flex items-center justify-between">
                            <div class="flex items-center">
                                <input id="remember-me" name="remember-me" type="checkbox" 
                                       class="h-4 w-4 text-red-600 focus:ring-red-500 border-gray-300 rounded">
                                <label for="remember-me" class="ml-2 block text-sm text-gray-700">Remember me</label>
                            </div>
                            <div class="text-sm">
                                <a href="#" class="font-medium text-red-600 hover:text-red-500">Forgot password?</a>
                            </div>
                        </div>
                        
                        <button type="submit" name="login" 
                                class="w-full inline-flex items-center justify-center px-4 py-3 bg-gradient-to-r from-red-600 to-orange-700 text-white rounded-lg hover:from-red-700 hover:to-orange-800 transition shadow-md">
                            <i class="fas fa-sign-in-alt mr-2"></i> Admin Sign In
                        </button>
                    </form>
                    
                    <div class="mt-8 pt-6 border-t border-gray-100 text-center">
                        <p class="text-sm text-gray-600">
                            Need a different role? 
                            <a href="login.php" class="font-medium text-red-600 hover:text-red-500 transition">Switch to general login</a>
                        </p>
                        <p class="text-sm text-gray-600 mt-2">
                            Don't have an account? 
                            <a href="register.php" class="font-medium text-red-600 hover:text-red-500 transition">Create one now</a>
                        </p>
                    </div>
                </div>
            </div>
            
            <!-- Footer note -->
            <div class="mt-8 text-center text-xs text-gray-500">
                <p>© 2024 Vehicle Service Tracker. All rights reserved.</p>
            </div>
        </div>
    </div>
</body>
</html>

