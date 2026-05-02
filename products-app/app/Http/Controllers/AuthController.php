<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\Validator;
use Illuminate\Http\Request;
use Carbon\Carbon;
use Illuminate\Support\Facades\Hash;
use App\Models\User;
use Illuminate\Auth\AuthenticationException;
use Auth;

class AuthController extends Controller
{
    public function logOut(){
        $user = Auth::user()->token();
        $user->revoke();
        return response()->json(['success'=>true,'message'=>'Logged out successfully.']);
    }

    public function login(Request $request){
        $validator = Validator::make($request->all(),[
    		'email'=>['required','email:rfc,dns'],
    		'password'=>['required','min:8']
    	]);

    	if($validator->fails()){
    		return $validator->errors()->all();
    	}

        $credentials=request(['email','password']);
        if(!Auth::attempt($credentials)){
            throw new AuthenticationException();
        }
    $user=$request->user();

    $tokenResult=$user->createToken('Personal Access Token');

    $data["user"]=$user;
    $data["access_token"]=$tokenResult->accessToken;
    $data["token_type"] = 'Bearer';
    if($data != null)
        return response()->json(['success'=>true,'data'=>$data,'message'=>'Logged in successfully.']);
    else
        return response()->json(['success'=>false]);

    }

    public function createAccount(Request $request){
        $validator = Validator::make($request->all(),[
    		'name'=>['required','min:3'],
    		'email'=>['required','email:rfc,dns','unique:users,email'],
    		'password'=>['required','min:8'],
            'phone'=>['required','min:10','max:10'],
    	]);

    	if($validator->fails()){
    		return $validator->errors()->all();
    	}
        $request['password']=Hash::make($request['password']);

        $name=$request->name;
        $email=$request->email;
        $phone=$request->phone;
        $password=$request->password;

        $user = User::query()->create([
        	'name'=>$name,
        	'email'=>$email,
            'phone'=>$phone,
        	'password'=>$password,
        ]);

        if($user->user_id)
            return response()->json(['success'=>true,'message'=>'Account created successfully.']);
        else
            return response()->json(['success'=>false]);

    }

    public function splashScreen(Request $request){

        return response()->json(['success'=>true]);
    }
}
