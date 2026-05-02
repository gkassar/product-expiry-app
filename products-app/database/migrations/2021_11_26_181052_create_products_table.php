<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateProductsTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('products', function (Blueprint $table) {
            $table->bigIncrements('product_id');
            $table->string('name');
            $table->text('image');
            $table->datetime('expiration');
           	$table->string('category');
           	$table->integer('quantity');
            $table->integer('likes');
            $table->integer('views');
            $table->integer('comments_no');
            $table->timestamps();
        });

        Schema::table('products',function(Blueprint $table){
        	$table->unsignedBigInteger('user_id');
        	$table->foreign('user_id')->references('user_id')
     			->on('users')->onDelete('cascade');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('products');
    }
}
