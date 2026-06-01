<?php

use App\Http\Controllers\WebAdminController;
use App\Http\Controllers\AdminAuthController;
use Illuminate\Support\Facades\Route;

Route::redirect('/', '/admin');

Route::prefix('admin')->group(function () {
    // Auth routes (unprotected)
    Route::get('/login', [AdminAuthController::class, 'showLogin'])->name('admin.login');
    Route::post('/login', [AdminAuthController::class, 'login']);
    Route::get('/register', [AdminAuthController::class, 'showRegister'])->name('admin.register');
    Route::post('/register', [AdminAuthController::class, 'register']);
    
    // Protected admin routes
    Route::middleware(['auth', 'admin'])->group(function () {
        Route::post('/logout', [AdminAuthController::class, 'logout'])->name('admin.logout');
        
        Route::get('/', [WebAdminController::class, 'dashboard'])->name('admin.dashboard');
        Route::get('/users/students', [WebAdminController::class, 'students'])->name('admin.users.students');
        Route::get('/users/admins', [WebAdminController::class, 'admins'])->name('admin.users.admins');
        Route::get('/stress', [WebAdminController::class, 'stress'])->name('admin.stress');
        Route::get('/appointments', [WebAdminController::class, 'appointments'])->name('admin.appointments');
        Route::post('/appointments/{appointment}/status', [WebAdminController::class, 'updateAppointmentStatus'])->name('admin.appointments.update');
        Route::get('/emergencies', [WebAdminController::class, 'emergencies'])->name('admin.emergencies');
        Route::post('/emergencies/{report}/status', [WebAdminController::class, 'updateEmergencyStatus'])->name('admin.emergencies.update');
    });
});
