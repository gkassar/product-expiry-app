<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Product extends Model
{
    use HasFactory;

    public $table='products';

    public $primaryKey = 'product_id';

    public $fillable=[
    	'name','image','expiration','category',
    	'quantity','likes','comments_no','views','user_id'
    ];

    public $timestamps=true;

}
