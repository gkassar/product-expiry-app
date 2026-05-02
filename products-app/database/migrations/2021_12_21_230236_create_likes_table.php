<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateLikesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('likes', function (Blueprint $table) {
            $table->bigIncrements('like_id');
            $table->boolean('like')->default(0);
        });

        Schema::table('likes',function(Blueprint $table){
            $table ->unsignedBigInteger('user_id');
            $table ->unsignedBigInteger('product_id');

            $table ->foreign('user_id')->references('user_id')->on('users')->onDelete('cascade');
            $table ->foreign('product_id')->references('product_id')->on('products')->onDelete('cascade');

        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('likes');
    }
}
