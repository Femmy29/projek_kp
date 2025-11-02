<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\User;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;
use SimpleSoftwareIO\QrCode\Facades\QrCode;

class AuthController extends Controller
{
    //REGISTER KARYAWAN / CEO
    public function register(Request $request)
    {
        $request->validate([
            'nik'   => 'required|string|max:20|unique:users',
            'nama'  => 'required|string|max:100',
            'email' => 'nullable|email|unique:users',
            'role'  => 'required|in:Ceo,karyawan',
            // password tidak wajib lagi
        ]);

        //generate qr unique
        $uniqueCode = Str::uuid();

        //auto password kalau CEO tidak isi
        $password = $request->password ?? "123456";

        $user = User::create([
            'nik' => $request->nik,
            'nama' => $request->nama,
            'email' => $request->email,
            'password' => Hash::make($password),
            'role' => $request->role,
            'qrcode' => $uniqueCode,
        ]);

        // ensure folder exists
        $path = public_path('qrcodes');
        if (!file_exists($path)) mkdir($path, 0777, true);

        // generate QR image
        $qrPath = $path . '/' . $user->id . '.png';
        QrCode::format('png')->size(250)->generate($uniqueCode, $qrPath);

        return response()->json([
            'message' => 'Register berhasil',
            'user' => $user,
            'qr_code_url' => url('qrcodes/' . $user->id . '.png'),
            'default_password' => $password // supaya CEO tau default pw kalau perlu
        ]);
    }

    //LOGIN (email ATAU nik)
    public function login(Request $request)
    {
        $request->validate([
            'login' => 'nullable|string',
            'email' => 'nullable|string',
            'password' => 'required|string',
        ]);

        $loginValue = $request->login ?? $request->email;

        $user = User::where('email', $loginValue)
            ->orWhere('nik', $loginValue)
            ->first();

        if (!$user || !Hash::check($request->password, $user->password)) {
            return response()->json(['message' => 'Login gagal, periksa NIK/Email & Password'], 401);
        }

        $token = $user->createToken('auth_token')->plainTextToken;

        return response()->json([
            'message' => 'Login berhasil',
            'token' => $token,
            'user' => $user,
        ]);
    }


    //LOGOUT
    public function logout(Request $request)
    {
        $request->user()->tokens()->delete();
        return response()->json(['message' => 'Logout berhasil']);
    }


    //daftar semua karyawan (CEO lihat / list employee)
    public function allUsers()
    {
        $users = User::where('role', 'karyawan')->get();

        return response()->json([
            'data' => $users
        ]);
    }


    //detail user (lihat qr codenya) 
    public function userDetail($id)
    {
        $user = User::find($id);

        if (!$user) return response()->json(['message' => 'User tidak ditemukan'], 404);

        return response()->json([
            'data' => $user,
            'qr_code_url' => url('qrcodes/' . $user->id . '.png'),
        ]);
    }
}
