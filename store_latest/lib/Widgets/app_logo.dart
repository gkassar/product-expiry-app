import 'package:flutter/cupertino.dart';

class the_app_logo extends StatelessWidget {
  const the_app_logo({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(

      padding: EdgeInsets.only(top: 30),
      child: Container(
        color: Color(0xFF232323),
        height: MediaQuery.of(context).size.height * .3,
        child: Stack(

        alignment: Alignment.center,
          
          children: [

            Positioned(

              child: Image(
                image: AssetImage('images/icons/logo_dark.png'),
              ),
            ),

Positioned(
  top: 200,
  child:   Directionality(
    textDirection: TextDirection.ltr,
    child: Row(
      children: [

        Text(
          'ShopL',
          style: TextStyle(
            color: Color(0xFF7E7E7E),

            fontSize: 25,
          ),
        ),
        Text(
          'y',
          style: TextStyle(
            color: Color(0xFFFF9A50),

            fontSize: 25,
          ),
        ),
        Text(
          'fter',
          style: TextStyle(
            color: Color(0xFF7E7E7E),

            fontSize: 25,
          ),
        ),

      ],
    ),
  ),
),

          ],
        ),
      ),
    );

  }
}
