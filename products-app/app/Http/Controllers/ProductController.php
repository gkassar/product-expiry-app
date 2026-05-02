<?php

namespace App\Http\Controllers;

use App\Models\Comments;
use App\Models\Product;
use App\Models\Prices;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Schema;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Auth\AuthenticationException;
use Intervention\Image\ImageManagerStatic as Image;

use Auth;
use Storage;
use DB;
use DateTime;
use Carbon\Carbon;

class ProductController extends Controller
{
    public function store(Request $request)
    {
        $user_id = Auth::user();
        $user_id = $user_id['user_id'];

    	$validator = Validator::make($request->all(),[
    		'name'=>['required','min:3','max:22'],
    		'encodedImage'=>['required','min:5'],
            'imageName'=>['required','min:1'],
    		'expiration'=>['required','date','after:today'],
    		'category'=>['required','min:3','max:22','in:dairy,meats,grains,cleaners,other,canned,beverage'],
    		'quantity'=>['required','gt:0'],
    		'price'=>['required','gt:0'],
    		'numOfDiscounts'=>['required','gt:0'],
            'ratio'=>['required','array'],
            'ratio.*'=>['required','distinct','gte:0','lt:100'],
            'date'=>['required','array'],
            'date.*'=>['required','date','after:today','before:expiration'],
    	]);
    	if($validator->fails()){
    		return $validator->errors()->all();
    	}

        //for images
        $imageData = base64_decode($request->encodedImage);
        file_put_contents('C:/xampp/htdocs/Products_images/'.((String)$request->imageName) ,$imageData );

    	$name=$request->name;
        $image='Products_images/'.((String)$request->imageName);
        $expiration=$request->expiration;
        $category=$request->category;
        $quantity=$request->quantity;
        $price=$request->price;

        $numOfDiscounts=$request->numOfDiscounts;
        $date=[];
		$ratio=[];
		$priceModified=[];

        for ($i=0;$i<$numOfDiscounts-1;$i++){
            array_push($date,$request->date[$i]);
        }
        for($i=0;$i<$numOfDiscounts;$i++){
            array_push($ratio,$request->ratio[$i]);
            array_push($priceModified,$price-($price*$ratio[$i]*0.01));
        }

        $product = Product::query()->create([
        	'name'=>$name,
        	'image'=>$image,
        	'expiration'=>$expiration,
        	'category'=>$category,
    		'quantity'=>$quantity,
            'likes'=>0,
            'views'=>0,
            'comments_no'=>0,
            'user_id'=>$user_id
        ]);
        for($i=0;$i<$numOfDiscounts-1;$i++){
            Prices::query()->create([
                'product_id'=>$product['product_id'],
                'priceModified'=>$priceModified[$i],
                'date'=>$date[$i]
            ]);
        }
        Prices::query()->create([
            'product_id'=>$product['product_id'],
            'priceModified'=>$priceModified[$i],
            'date'=>$expiration
        ]);

        if($product->product_id)
            return response()->json(['message'=>'Created DB entry successfully.','success'=>true]);
        else
            return response()->json(['message'=>'Failed to create DB entry.','success'=>false]);
    }

    /**
     * Display the specified resource.
     *
     * @param  \App\Models\Product  $product
     * @return \Illuminate\Http\Response
     */

    public function search()
    {
        $search=request()->query('search');

        $result1=DB::table('products')->select(['name','image','product_id','views','likes','comments_no'])->where('name',$search)->get();
        $result2=DB::table('products')->select(['name','image','product_id','views','likes','comments_no'])->where('expiration',$search)->get();
        $result3=DB::table('products')->select(['name','image','product_id','views','likes','comments_no'])->where('category',$search)->get();

        for ($i=0; $i < count($result1); $i++) {
            $result1[$i]->price=$this->getPrice($result1[$i]->product_id);
        }
        for ($i=0; $i < count($result2); $i++) {
            $result2[$i]->price=$this->getPrice($result2[$i]->product_id);
        }
        for ($i=0; $i < count($result3); $i++) {
            $result3[$i]->price=$this->getPrice($result3[$i]->product_id);
        }

        $result=array_merge($result1->toArray(),$result2->toArray(),$result3->toArray());

        return response()->json(['data'=>$result,'success'=>true]);

    }

	public function getPrice($id)
	{
		$today = new DateTime();
		$priceModified=DB::table('prices')->select('priceModified')->where('product_id',$id)->get();
		$date=DB::table('prices')->select('date')->where('product_id',$id)->get();

        $today = Carbon::instance($today);

        $j = 0;

		for($i=0;$i<count((array)$date);$i++){
		$datetime=strtotime($date[$i]->date);
		$dateTime=date('d-m-Y h:i:s',$datetime);
		$dateTime=Carbon::parse($dateTime);

		if($today->lte($dateTime)){
				$j=$i;
                break;
			}
		}
		return $priceModified[$j]->priceModified;

	}

    public function returnUser($user_id)
    {
        $result = DB::table('users')->select('name','email','phone')->where('user_id',$user_id)->get();
        return $result;
    }

	public function show($id)
	{
        $user_id = Auth::user();
        $user_id = $user_id['user_id'];

        $product_id =$id;

		$result=DB::table('products')->where('product_id',$product_id)->get();

        $personally_liked = DB::table('likes')->where([['product_id',$product_id],['user_id',$user_id]])->get('like');
        $personally_liked=json_decode($personally_liked,true);
        if($personally_liked==null)
            $personally_liked = false;
        else
            $personally_liked=$personally_liked[0]['like'];

		$price=$this->getPrice($product_id);

        $result=json_decode($result);
		$result['0']->price=$price;
        $result['0']->personally_liked = $personally_liked;

        $views = DB::table('products')->select('views')->where('product_id',$product_id)->get();
        $views = $views[0]->views+1;
        DB::table('products')->where('product_id',$product_id)->update(['views'=>$views]);
        $user_data = $this->returnUser($result['0']->user_id);
        $result['0']->user_name = $user_data['0']->name;
        $result['0']->phone = $user_data['0']->phone;
        $result['0']->email = $user_data['0']->email;
        if($result['0']->personally_liked ==1)
            $result['0']->personally_liked=true;
        if($result['0']->personally_liked ==0)
            $result['0']->personally_liked=false;

        return response()->json(['data'=>$result]);
	}

	public function returnAll()
    {
        $result=DB::table('products')->select(['name','image','product_id','views','likes','comments_no'])->get();
        for($i=0;$i<count($result);$i++)
        {
            $result[$i]->price=$this->getPrice($result[$i]->product_id);
        }
        return response()->json(['data'=>$result]);
    }

    public function filter()
    {
    	$now = new DateTime('now');
    	$print=DB::table('products')->where( function ($query) use ($now) {$query->where('expiration','<',$now);})->delete();
    }

    public function update($id,Request $request)
    {
        $user_id = Auth::user();
        $user_id=$user_id['user_id'];

        $expiration=DB::table('products')->where('product_id',$id)->get('expiration');
        $expiration=$expiration[0]->expiration;

        $imageData = base64_decode($request->encodedImage);
        file_put_contents('C:/xampp/htdocs/Products_images/'.((String)$request->imageName) ,$imageData );

    	$name=$request->name;
        $image='Products_images/'.((String)$request->imageName);
        $category=$request->category;
        $quantity=$request->quantity;
        $price=$request->price;

        $numOfDiscounts=$request->numOfDiscounts;
        $date=[];
		$ratio=[];
		$priceModified=[];

        for ($i=0;$i<$numOfDiscounts-1;$i++){
            array_push($date,$request->date[$i]);
        }
        for($i=0;$i<$numOfDiscounts;$i++){
            array_push($ratio,$request->ratio[$i]);
            array_push($priceModified,$price-($price*$ratio[$i]*0.01));
        }

    	$validator = Validator::make($request->all(),[
    		'name'=>['required','min:3','max:22'],
            'encodedImage'=>['required','min:5'],
            'imageName'=>['required','min:1'],
    		'category'=>['required','min:3','max:22','in:dairy,meats,grains,cleaners,other,canned,beverage'],
    		'quantity'=>['required','gt:0'],
    		'price'=>['required','gt:0'],
    		'numOfDiscounts'=>['required','gt:0'],
            'ratio'=>['required','array'],
            'ratio.*'=>['required','distinct','gte:0','lt:100'],
            'date'=>['required','array'],
            'date.*'=>['required','date','after:today'],
    	]);
    	if($validator->fails()){
    		return $validator->errors()->all();
    	}

        $product_user_id=DB::table('products')->where('product_id',$id)->get('user_id');
        $product_user_id=json_decode($product_user_id,true);
        $product_user_id=$product_user_id[0]['user_id'];

        if($user_id == $product_user_id){
            DB::table('products')->where('product_id',$id)->update(['name'=>$name,'quantity'=>$quantity,'image'=>$image,'category'=>$category]);
            DB::table('prices')->where('product_id',$id)->delete();
            for($i=0;$i<$numOfDiscounts-1;$i++){
               Prices::query()->create([
                   'product_id'=>$id,
                   'priceModified'=>$priceModified[$i],
                   'date'=>$date[$i],
               ]);
            }
            Prices::query()->create([
                'product_id'=>$id,
                'priceModified'=>$priceModified[$i],
                'date'=>$expiration,
            ]);

        return response()->json(['message'=>'updated successfully.','success'=>true]);
        }
        else
            return response()->json(['message'=>'you are not the owner of this product.','success'=>false],401);
    }


    public function destroy($id)
    {
        $product_user_id=DB::table('products')->where('product_id',$id)->get('user_id');
        $product_user_id=json_decode($product_user_id,true);
        $product_user_id=$product_user_id[0]['user_id'];

        $user_id = Auth::user();
        $user_id=$user_id['user_id'];

        if($user_id == $product_user_id){
            DB::delete('delete from products where product_id = ?', [$id]);
            return response()->json(['message'=>'Successfully deleted DB entry.','success'=>true]);
        }
        else {
            return response()->json(['message'=>"you don't own this product",'success'=>false],401);
        }
    }

    public function addLike($product_id){
        $user_id = Auth::user();
        $user_id = $user_id['user_id'];

        $likes = DB::table('products')->select('likes')->where('product_id',$product_id)->get();
        $likes = $likes[0]->likes+1;

        $b = DB::table('likes')->where([['product_id',$product_id],['user_id',$user_id]])->get('like');
        $b=json_decode($b,true);

        if(DB::table('likes')->where([['product_id',$product_id],['user_id',$user_id]])->exists()){
            if(!$b[0]['like']){
                DB::table('likes')->where('product_id',$product_id)->where('user_id',$user_id)->update(['like'=>true]);
                DB::table('products')->where('product_id',$product_id)->update(['likes'=>$likes]);
                return response()->json(['success'=>true]);
            }
            else
                return response()->json(['success'=>false,'message'=>"can't update because you already like this."]);
        }
        else {
            DB::table('likes')->insert(['like'=>true,'product_id'=>$product_id,'user_id'=>$user_id]);
            DB::table('products')->where('product_id',$product_id)->update(['likes'=>$likes]);
            return response()->json(['success'=>true]);
        }
    }

    public function removeLike($product_id){
        $user_id = Auth::user();
        $user_id = $user_id['user_id'];

        $likes = DB::table('products')->select('likes')->where('product_id',$product_id)->get();
        $likes = $likes[0]->likes-1;

        $b = DB::table('likes')->where([['product_id',$product_id],['user_id',$user_id]])->get('like');
        $b=json_decode($b,true);

        if(DB::table('likes')->where([['product_id',$product_id],['user_id',$user_id]])->exists()){
            if($b[0]['like']){
                DB::table('likes')->where('product_id',$product_id)->where('user_id',$user_id)->update(['like'=>false]);
                DB::table('products')->where('product_id',$product_id)->update(['likes'=>$likes]);
                return response()->json(['success'=>true]);
            }
            else {
                return response()->json(['success'=>false,'message'=>"you didn't like this product."]);
            }
        }
        else {
            DB::table('likes')->insert(['product_id'=>$product_id,'user_id'=>$user_id,'like'=>false]);
            return response()->json(['success'=>false]);
        }
    }

    public function addComment(Request $request,$product_id){
        $user_id = Auth::user();
        $user_id = $user_id['user_id'];

        $comments_no = DB::table('products')->select('comments_no')->where('product_id',$product_id)->get();
        $comments_no = $comments_no[0]->comments_no+1;
        DB::table('products')->where('product_id',$product_id)->update(['comments_no'=>$comments_no]);

        $comment = $request->query('comment');

        comments::query()->create([
                                        'Comments'=>$comment,
                                        'product_id'=>$product_id,
                                        'user_id'=>$user_id
                                    ]);
        return response()->json(['success'=>true]);
    }

    public function returnComments($product_id){
        $data = DB::table('comments')->where('product_id',$product_id)->get();
        for($i=0;$i<count($data);$i++){
            $user = app('App\Http\Controllers\UserController')->returnUserName($data[$i]->user_id);
            $data[$i]->user_name = $user['0']->name;
        }

        return response()->json(['success'=>true,'data' =>$data]);
    }

    public function returnMyProducts(){
        $user_id = Auth::user();
        $user_id = $user_id['user_id'];

        $result=DB::table('products')->select(['name','image','product_id','views','likes','comments_no'])->where('user_id',$user_id)->get();
        for($i=0;$i<count($result);$i++){
            $result[$i]->price = $this->getPrice($result[$i]->product_id);
        }
        return response()->json(['data'=>$result,'success'=>true]);

    }

}

