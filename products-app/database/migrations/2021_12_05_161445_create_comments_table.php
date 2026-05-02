<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateCommentsTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('comments', function (Blueprint $table) {
            $table->bigIncrements('comment_id');
            $table->longText('Comments');
            $table->timestamps();
        });

        Schema::table('comments',function(Blueprint $table){
        	$table->unsignedBigInteger('user_id')->nullable();
        	$table->unsignedBigInteger('product_id')->nullable();

        	$table->foreign('user_id')->references('user_id')
     			->on('users')->onDelete('cascade');

        	$table->foreign('product_id')->references('product_id')
     			->on('products')->onDelete('cascade');

        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('comments');
    }
}
