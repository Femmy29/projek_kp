<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Absensi;
use App\Models\Gaji;
use App\Models\User;

class CEOController extends Controller
{
    //Lihat semua absensi
    public function absensiAll()
    {
        $data = Absensi::with(['user', 'lokasi'])->get();
        return response()->json($data);
    }

    // Lihat semua gaji
    public function gajiAll()
    {
        $data = Gaji::with('user')->get();
        return response()->json($data);
    }
    // liat semua user
    public function usersAll()
{
    $data = User::all();
   return response()->json([
        'data' => User::all()
    ]);
}
}

