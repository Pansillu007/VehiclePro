<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\VehicleController;
use App\Http\Controllers\Api\ServiceRecordController;
use App\Http\Controllers\Api\AuthController;

Route::post('/register', [AuthController::class, 'register']);
Route::post('/login', [AuthController::class, 'login']);

Route::middleware('auth:sanctum')->group(function () {
    Route::post('/logout', [AuthController::class, 'logout']);
    Route::get('/user', function (Request $request) {
        return $request->user();
    });

    // Vehicles CRUD
    Route::apiResource('vehicles', VehicleController::class);
    
    // Services for a Vehicle
    Route::get('vehicles/{vehicle}/services', [ServiceRecordController::class, 'index']);
    Route::post('vehicles/{vehicle}/services', [ServiceRecordController::class, 'store']);
});
