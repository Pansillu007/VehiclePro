<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Vehicle Service Tracker</title>
    <link href="./assets/app.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .logo {
            width: 64px;
            height: 64px;
            background-color: #191970;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
            font-size: 24px;
        }
    </style>
</head>
<body class="bg-gradient-to-br from-blue-50 to-indigo-100 min-h-screen">
    <!-- Header with Logo -->
    <header class="bg-white shadow-md py-4">
        <div class="container mx-auto px-4 flex items-center">
            <div class="logo mr-3">VST</div>
            <h1 class="text-xl font-bold text-gray-800">Vehicle Service Tracker</h1>
        </div>
    </header>

    <div class="container mx-auto px-4 py-12">
        <div class="max-w-4xl mx-auto text-center">
            <h1 class="text-4xl md:text-5xl font-bold text-gray-800 mb-6">Vehicle Service History & Maintenance Tracking System</h1>
            
            <p class="text-xl text-gray-600 mb-10 max-w-2xl mx-auto">
                Track your vehicle services online. Service centers manage records. Owners view full history securely.
            </p>
            
            <!-- Video Section -->
            <div class="mb-12 bg-gray-800 rounded-xl overflow-hidden shadow-xl max-w-3xl mx-auto">
                <div class="aspect-w-16 aspect-h-9">
                    <iframe 
                        src="https://www.youtube.com/embed/kOxJybGOFlc?autoplay=0&mute=1&loop=0&controls=1" 
                        title="Vehicle Service Tracker Demo" 
                        frameborder="0" 
                        allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" 
                        allowfullscreen
                        class="w-full h-64 md:h-96">
                    </iframe>
                </div>
            </div>
            
            <div class="flex flex-col sm:flex-row justify-center gap-4 mb-12">
                <a href="../auth/login.php" class="btn-brand inline-flex items-center justify-center px-8 py-4 shadow-lg transition transform hover:-translate-y-1">
                    <i class="fas fa-sign-in-alt mr-3"></i> Login
                </a>
                <a href="../auth/register.php" class="btn-brand inline-flex items-center justify-center px-8 py-4 shadow-lg transition transform hover:-translate-y-1">
                    <i class="fas fa-user-plus mr-3"></i> Register
                </a>
            </div>
            
            <div class="card max-w-3xl mx-auto">
                <h2 class="text-2xl font-semibold text-gray-800 mb-6">System Features</h2>
                <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
                    <div class="bg-blue-50 p-6 rounded-lg">
                        <div class="text-blue-600 text-3xl mb-3">
                            <i class="fas fa-car"></i>
                        </div>
                        <h3 class="font-semibold text-lg mb-2">For Vehicle Owners</h3>
                        <p class="text-gray-600">Track your vehicle's service history and maintenance records</p>
                    </div>
                    <div class="bg-green-50 p-6 rounded-lg">
                        <div class="text-green-600 text-3xl mb-3">
                            <i class="fas fa-tools"></i>
                        </div>
                        <h3 class="font-semibold text-lg mb-2">For Service Centers</h3>
                        <p class="text-gray-600">Manage service records and track customer vehicles</p>
                    </div>
                    <div class="bg-purple-50 p-6 rounded-lg">
                        <div class="text-purple-600 text-3xl mb-3">
                            <i class="fas fa-history"></i>
                        </div>
                        <h3 class="font-semibold text-lg mb-2">Complete History</h3>
                        <p class="text-gray-600">Access comprehensive maintenance and service logs</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>


