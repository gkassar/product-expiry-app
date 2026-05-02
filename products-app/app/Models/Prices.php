<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Prices extends Model
{
    use HasFactory;

    public $table='prices';

    protected $fillable = [
        'priceModified','date','product_id'
    ];

    public $timestamps=true;
}
