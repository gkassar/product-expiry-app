<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class likes extends Model
{
    use HasFactory;

    public $table='likes';

    public $primaryKey = 'like_id';

    protected $fillable = [
        'like','user_id','product_id'
    ];
}
