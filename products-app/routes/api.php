<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| is assigned the "api" middleware group. Enjoy building your API!
|
*/

Route::prefix('auth')->middleware('auth:api')->group(function(){
    Route::post('logout','AuthController@logOut');
    Route::get('check_valid','AuthController@splashSCreen');
});

Route::prefix('auth')->group(function(){
    Route::post('sign-up','AuthController@createAccount');
    Route::post('login','AuthController@logIn');
});

Route::prefix('products')->middleware('auth:api')->group(function(){
	Route::get('/MyProducts','ProductController@returnMyProducts');
	Route::post('/','ProductController@store');
	Route::get('/show/{id}','ProductController@show');
	Route::get('/search','ProductController@search');
	Route::get('/returnAll','ProductController@returnAll');
	Route::post('/{product}','ProductController@update');
	Route::delete('/{product}','ProductController@destroy');
    Route::post('/addLikes/{id}','ProductController@addLike');
    Route::post('/removeLikes/{id}','ProductController@removeLike');
    Route::get('/addComments/{id}','ProductController@addComment');
    Route::get('/returnComments/{id}','ProductController@returnComments');
});

Route::prefix('users')->middleware('auth:api')->group(function(){
	Route::get('/','UserController@show');
	Route::put('/{user}','UserController@update');
	Route::delete('/','UserController@destroy');
});
