<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\User;
use Illuminate\Support\Facades\Validator;
use DB;
use Auth;

class UserController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function destroy()
    {
        $user_id = Auth::user();
        $user_id=$user_id['user_id'];

        DB::table('users')->where('user_id',$user_id)->delete();
        return response()->json(['success'=>true,'message'=>"deleted account successfully."]);
    }

    /**
     * Display the specified resource.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function show()
    {
        $user_id = Auth::user();
        $user_id=$user_id['user_id'];

        $result=DB::table('users')->where('user_id',$user_id)->get(['name','email','phone','created_at']);
        return response()->json(['data'=>$result,'success'=>true]);
    }

    public function returnUserName($id){
        $result=DB::table('users')->where('user_id',$id)->get(['name']);
        return $result;
    }
}
