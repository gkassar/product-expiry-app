import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:store/Screens/comments/comments_controller.dart';
import 'package:store/constants.dart';

class CommentsScreen extends StatefulWidget {
  @override
  State<CommentsScreen> createState() => _CommentsScreenState();
}

class _CommentsScreenState extends State<CommentsScreen> {
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();

  CommentsController controller=CommentsController();

  @override
  Widget build(BuildContext context) {

    return  Scaffold(
      backgroundColor: kMainColor,
      appBar: AppBar(
        backgroundColor: kOrange,
        title: Padding(
          padding: EdgeInsets.symmetric(horizontal: 85),
          child: Text('Comments',),
        ),
      ),
      body: SafeArea(
        child: ListView(

          children: [
            SizedBox(height: 15,),
            Center(
              child: Form(
                key: _globalKey,
                child: Container(
                  width: 350,
                  child: TextFormField(

                    onChanged: (value) {
                      controller.comment=value;
                    },
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Comment Is Empty ! ';
                      }
                    },
                    cursorColor: kMainColor,
                    decoration: InputDecoration(
                      hintText: 'Add a Comments'.tr,
                      prefixIcon: GestureDetector(
                        onTap: (){
                          if (_globalKey.currentState!.validate()) {
                            //do something
                            //Navigator.pushNamed(context, Home.id);
                            AddComment();


                          }
                        },
                        child: Icon(
                          Icons.send,
                          color: kOrange,
                        ),
                      ),
                      filled: true,
                      fillColor: kBorderColor,
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: Color(0xFFFF6B00),
                          )),
                      focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xFFFF6B00),
                          )),
                      border: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xFFFF6B00),
                          )),
                    ),
                  ),

                ),
              ),
            ),
            Center(
              child: Container(
                decoration: BoxDecoration(
                    color: kOrange,
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20),bottomRight: Radius.circular(20))

                ),
                child: TextButton(onPressed: (){

                  ShowComments();


                }, child: Text('Show Comments'.tr,

                  style: TextStyle(
                    color: kBorderColor,
                  ),


                )),
              ),
            ),
            SizedBox(height: 15,),

Obx((){
  if(controller.isLoading.isTrue){
    return Center(child: CircularProgressIndicator(

      color: kOrange,

    ));
  }
  else return  Directionality(
    textDirection: TextDirection.ltr,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        decoration: BoxDecoration(
          color: kMainColor,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(20),
            topLeft: Radius.circular(20),
          ),
        ),
        height: MediaQuery.of(context).size.height -200,
        child: GridView.builder(
          itemCount: controller.commentsList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1,
            childAspectRatio: 5,
          ),
          itemBuilder: (context, index) =>  Padding(
            padding: EdgeInsets.symmetric(horizontal: 22,vertical: 6),
            child: Container(


              decoration: BoxDecoration(
                color: kBorderColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: kOrange),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [

                  Padding(
                    padding: EdgeInsets.only(right: 270,top: 5),
                    child: Text(controller.commentsList[index].userName,
                      style: TextStyle(
                        fontWeight: FontWeight.w900,

                      ),

                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 70,top: 10),
                    child: Text(controller.commentsList[index].comments,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: kGrey,
                      ),


                    ),
                  )

                ],
              ),



            ),
          ),
        ),
      ),
    ),
  );
})




          ],
        ),
      ),



    );
  }

  void AddComment()async{
    // EasyLoading.show(
    //   status: 'Loading...',
    //   dismissOnTap: true,
    // );

    await controller.addCommentOnClick();
    if (controller.commentStatus) {

      EasyLoading.showSuccess(controller.message);
      //Get.offAllNamed('/home');
    } else {
      EasyLoading.showError(
        controller.message,
        duration: Duration(seconds: 10),
        dismissOnTap: true,
      );

      print('error here');
    }
  }
  void ShowComments()async{
    // EasyLoading.show(
    //   status: 'Loading...',
    // );

    await controller.showCommentsOnClick();
    if (controller.commentStatus) {

      EasyLoading.showSuccess(controller.message);
      Get.offAllNamed('/home');
    } else {
      EasyLoading.showError(
        controller.message,
        duration: Duration(seconds: 10),
        dismissOnTap: true,
      );

      print('error here');
    }
  }
}
