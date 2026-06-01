<?php

use App\Http\Controllers\WellnessApiController;
use Illuminate\Support\Facades\Route;
use Illuminate\Http\Request;

Route::get('/health', [WellnessApiController::class, 'health']);

Route::post('/register', [\App\Http\Controllers\AuthController::class, 'register']);
Route::post('/login', [\App\Http\Controllers\AuthController::class, 'login']);

Route::middleware('auth:sanctum')->group(function () {
    Route::get('/user', function (Request $request) {
        return $request->user();
    });
    Route::put('/user', [\App\Http\Controllers\AuthController::class, 'updateProfile']);

    Route::post('/logout', [\App\Http\Controllers\AuthController::class, 'logout']);
    
    Route::get('/stress-check-ins', [WellnessApiController::class, 'stressIndex']);
    Route::post('/stress-check-ins', [WellnessApiController::class, 'stressStore']);

    Route::get('/appointments', [WellnessApiController::class, 'appointmentIndex']);
    Route::post('/appointments', [WellnessApiController::class, 'appointmentStore']);
    Route::patch('/appointments/{appointment}/status', [WellnessApiController::class, 'appointmentStatus']);

    Route::get('/emergency-reports', [WellnessApiController::class, 'emergencyIndex']);
    Route::post('/emergency-reports', [WellnessApiController::class, 'emergencyStore']);
});
