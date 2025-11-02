<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Gaji extends Model
{
    use HasFactory;

    protected $fillable = [
        'user_id',
        'total_jam',
        'gaji_per_jam',
        'total_gaji',
        'periode',
    ];


 public function user() {
    return $this->belongsTo(User::class);
 }
}
