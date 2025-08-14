import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {

  const MyButton({super.key, required this.image, required this.text, required this.color, required this.radius, required this.onPressed });

  final Widget image;
  final Widget text;
  final Color color;
  final double radius;
  final VoidCallback onPressed;


  @override
  Widget build(BuildContext context) {
    return ButtonTheme(
      height: 50,
      child: ElevatedButton(onPressed: onPressed, child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly, //텍스트를 자연스럽게 중앙에 배치해준다.
        children: [
          //Image.asset('image/glogo.png'),
          image,
          text,
          //Text('Login with Google', style: TextStyle(color: Colors.black87, fontSize: 15),),
          Opacity(opacity: 0.0, child: Image.asset('image/glogo.png'),)
        ],
      ),
        style: ElevatedButton.styleFrom(backgroundColor: /*Colors.white*/ color),
      ),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
              Radius.circular(54)
          )
      ),
    );
  }
}
