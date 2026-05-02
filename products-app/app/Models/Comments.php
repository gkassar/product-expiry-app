<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Comments extends Model
{
    use HasFactory;

    public $table='comments';

    public $primaryKey = 'comment_id';

    protected $fillable = [
        'Comments','user_id','product_id'
    ];

    public $timestamps=true;
}
