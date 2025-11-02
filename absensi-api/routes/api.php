<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\AbsensiController;
use App\Http\Controllers\CEOController;

Route::post('/register', [AuthController::class, 'register']);
Route::post('/login', [AuthController::class, 'login']);

Route::middleware('auth:sanctum')->group(function () {
    Route::post('/logout', [AuthController::class, 'logout']);

    //penambahan karyawan
    Route::get('/users', [AuthController::class, 'allUsers'])->middleware('auth:sanctum');

    // Karyawan (akun bersama)
    Route::post('/absen/scan', [AbsensiController::class, 'scan']);
    Route::get('/absen/history/all', [AbsensiController::class, 'allHistory']);

    // CEO
    Route::middleware('role:ceo')->group(function () {
        Route::get('/ceo/absensi', [CEOController::class, 'absensiAll']);
        Route::get('/ceo/gaji', [CEOController::class, 'gajiAll']);
         Route::get('/ceo/users', [CEOController::class, 'usersAll']);
    });
});
