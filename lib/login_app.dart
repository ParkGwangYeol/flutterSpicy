import 'package:flutter/material.dart';
import 'package:flutterpractice_hard/my_button.dart';

class Login2 extends StatelessWidget {
  const Login2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Sign In',
          style: TextStyle(color: Colors.white),),
        centerTitle: true,
        elevation: 0.2,
      ),
      body: _buildButton(),
    );
  }

  //private 멤버
  Widget _buildButton() {
    return Padding(padding: EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          MyButton( //my_button.dart에 있음.
            image: Image.asset('image/glogo.png'),
            text: Text('Login With Google', style: TextStyle(color: Colors.black87, fontSize: 15),),
            color: Colors.white,
            radius: 4,
            onPressed: (){

            },
          )
        ],
      ),
    );
  }
}
