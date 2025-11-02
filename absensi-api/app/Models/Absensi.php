<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Absensi extends Model
{
  use HasFactory;

    protected $fillable = [
        'user_id',
        'lokasi_id',
        'waktu_masuk',
        'waktu_keluar',
    ];

public function user() {
    return $this->belongsTo(User::class);
}

public function lokasi(){
    return $this->belongsTo(Lokasi::class);
 }
}
