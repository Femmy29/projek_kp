<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Absensi;
use App\Models\User;
use App\Models\Gaji;
use Carbon\Carbon;

class AbsensiController extends Controller
{
    // Absen Masuk (manual)
    public function masuk(Request $request)
    {
        $user = $request->user();

        $absensi = Absensi::create([
            'user_id' => $user->id,
            'lokasi_id' => $request->lokasi_id,
            'waktu_masuk' => Carbon::now(),
        ]);

        return response()->json([
            'message' => 'Absen masuk berhasil',
            'data' => $absensi
        ]);
    }

    //Absen Keluar (manual)
    public function keluar(Request $request)
    {
        $user = $request->user();

        $absensi = Absensi::where('user_id', $user->id)
            ->whereNull('waktu_keluar')
            ->latest()
            ->first();

        if (!$absensi) {
            return response()->json(['message' => 'Belum absen masuk'], 400);
        }

        $absensi->update(['waktu_keluar' => now()]);

        // Hitung total jam kerja 
        $jamKerja = $absensi->waktu_masuk->diffInHours(now());

        // Gaji per jam (contoh: Rp10.000/jam)
        $gajiPerJam = 10000;
        $gajiHariIni = $jamKerja * $gajiPerJam;

        // Tambahkan ke tabel gaji
        $periode = now()->format('m-Y');
        $gaji = Gaji::firstOrNew([
            'user_id' => $user->id,
            'periode' => $periode
        ]);

        $gaji->total_jam = ($gaji->total_jam ?? 0) + $jamKerja;
        $gaji->total_gaji = ($gaji->total_gaji ?? 0) + $gajiHariIni;
        $gaji->save();

        return response()->json([
            'message' => 'Absen keluar berhasil',
            'jam_kerja' => $jamKerja,
            'gaji_harian' => $gajiHariIni,
            'data' => $absensi
        ]);
    }

    // Riwayat Absensi Semua Karyawan
    public function allHistory()
    {
        $data = Absensi::with('user', 'lokasi')
            ->orderBy('waktu_masuk', 'desc')
            ->get()
            ->map(function ($absen) {
                return [
                    'user_nama' => $absen->user->nama ?? '-',
                    'tanggal' => Carbon::parse($absen->waktu_masuk)->format('d-m-Y'),
                    'jam_masuk' => Carbon::parse($absen->waktu_masuk)->format('H:i'),
                    'jam_keluar' => $absen->waktu_keluar ? Carbon::parse($absen->waktu_keluar)->format('H:i') : null,
                    'lokasi' => $absen->lokasi->nama_lokasi ?? '-',
                ];
            });

        return response()->json(['data' => $data]);
    }

    // Scan QR Code untuk Absen Masuk / Keluar
    public function scan(Request $request)
    {
        $request->validate(['qrcode' => 'required|string']);

        $user = User::where('qrcode', $request->qrcode)->first();

        if (!$user) {
            return response()->json(['message' => 'QR Code tidak valid'], 404);
        }

        $today = now()->toDateString();
        $absen = Absensi::where('user_id', $user->id)
                        ->whereDate('waktu_masuk', $today)
                        ->first();

        if (!$absen) {
            //  Absen Masuk
            Absensi::create([
                'user_id' => $user->id,
                'waktu_masuk' => now(),
            ]);

            return response()->json(['message' => "Absen masuk untuk {$user->nama} berhasil"]);
        } else {
            // Absen Keluar
            $absen->update(['waktu_keluar' => now()]);
            return response()->json(['message' => "Absen keluar untuk {$user->nama} berhasil"]);
        }
    }
}
