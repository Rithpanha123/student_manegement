<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\DashboardController;

// ផ្លូវដើម (Redirect ទៅកាន់ Login)
Route::redirect('/', '/login');

// Login Routes
Route::get('/login', [AuthController::class, 'index'])->name('login');
Route::post('/login', [AuthController::class, 'login'])->name('login.post');
Route::post('/logout', [AuthController::class, 'logout'])->name('logout');

// Protected Routes (ទាមទារឱ្យ Login មុនសិន)
Route::middleware(['auth'])->group(function () {

    // General Dashboard (កែឈ្មោះ route មកជា 'dashboard' វិញ ដើម្បីងាយស្រួលហៅប្រើ)
    Route::get('/dashboard', [DashboardController::class, 'index'])->name('dashboard');

    // ==========================================
    // 1. Dashboard សម្រាប់អ្នកគិតលុយ (Cashier)
    // ==========================================
    Route::middleware(['role:Cashier,អ្នកគិតលុយ'])->group(function () {
        Route::get('/cashier/dashboard', function () {
            // កែ path ឱ្យត្រូវជាមួយ folder layouts/dashboard របស់អ្នក
            return view('layouts.dashboard.home'); 
        })->name('cashier.dashboard');
        
        Route::view('/invoices', 'invoices.index')->name('invoices');
        Route::view('/bills', 'bills.index')->name('bills');
    });

    // ==========================================
    // 2. Dashboard សម្រាប់គ្រូ (Teacher)
    // ==========================================
    Route::middleware(['role:Teacher,គ្រូ'])->group(function () {
        Route::get('/teacher/dashboard', function () {
            // សូមពិនិត្យមើលថា តើមាន folder layouts/teacher/dashboard ឬយ៉ាងណា
            // បើគ្មាន អាចប្តូរទៅ view('layouts.dashboard.home') ឬតាមទីតាំងពិតប្រាកដ
            return view('layouts.teacher.dashboard'); 
        })->name('teacher.dashboard');

        Route::view('/classes', 'classes.index')->name('classes');
        Route::view('/students', 'students.index')->name('students');
    });

    // ==========================================
    // 3. Dashboard សម្រាប់សិស្ស (Student)
    // ==========================================
    Route::middleware(['role:Student,សិស្ស'])->group(function () {
        Route::get('/student/dashboard', function () {
            return view('layouts.student.dashboard');
        })->name('student.dashboard');
    });

    // ==========================================
    // Admin & General Management Routes
    // ==========================================
    Route::prefix('admin')->name('admin.')->group(function () {
        Route::resource('users', UserController::class);
    });

    // Routes ទូទៅផ្សេងទៀត
    Route::view('/staffs', 'staffs.index')->name('staffs');
    Route::view('/plates', 'plates.index')->name('plates');
    Route::view('/transport', 'transport.index')->name('transport');

});