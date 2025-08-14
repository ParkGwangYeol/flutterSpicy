import 'package:flutter/material.dart';

import 'dice.dart';
import 'login_app.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dice game',
      home:
      //MyKey()
      //Home()
      Login2()
      //LogIn(),
    );
  }
}

class MyKey extends StatelessWidget {

  //const MyKey({Key? key}) : super(key: key); //key와 state 바인딩
  final counterKey = GlobalKey<_CounterState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Global Key'),
      ),
      body: Center(
        child: Counter(
          key: counterKey,
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        counterKey.currentState?.increment();
      },
      child: Icon(Icons.add, color: Colors.white,),
      ),
    );
  }
}
class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int count = 0;
  void increment(){
    setState(() {
      count++;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Count Number: $count'),
    );
  }
}



//=================================================================================================

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  String result = 'no data found';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Future Test'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(padding: EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(onPressed: (){
                futureTest();
              }, child: Text('Future Test', style: TextStyle(fontSize: 20),
              ),
              ),
              SizedBox(
                height: 20,
              ),
              Text(result,
              style: TextStyle(fontSize: 20, color: Colors.redAccent),
              ),
              Divider(height: 20, thickness: 2,),
              FutureBuilder(
                  future: myFuture(),
                  builder: (context, snapshot){
                    if(snapshot.connectionState == ConnectionState.done){
                      return Text(snapshot.data!,
                        style: TextStyle(fontSize: 20, color: Colors.blue));
                    }
                    return CircularProgressIndicator();
              })
            ],
          ),
        ),
      ),
    );
  }

  Future<void> futureTest() async {

    await Future.delayed(Duration(seconds: 3))
        .then((value){
      print('Here coms second');
          //이 위젯의 상태가 변경되었으니 다시 그려줘"라고 요청하는 트리거 역할
          //Element Tree에 있는 해당 Element를 마킹(mark)해서 다시 빌드하게 설정
        setState(() {
          this.result = 'The data is fetched';
          print(result);
          print('Here coms third');
        });
    });
    print('Here coms first');
  }

  Future<String> myFuture() async {
    await Future.delayed(Duration(seconds: 2));
    return 'another Future completed';
  }
}



//========================================================================================================

class LogIn extends StatefulWidget {
  @override
  State<LogIn> createState() => _LogInState();
}



class _LogInState extends State<LogIn> {

  bool emailField = true;

  TextEditingController controller = TextEditingController();
  TextEditingController controller2 = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Log in'),
          backgroundColor: Colors.redAccent,
          centerTitle: true,
          leading: IconButton(
              icon: Icon(Icons.menu),
              onPressed: (){}
          ),
          actions: <Widget>[
            IconButton(
                icon: Icon(Icons.search),
                onPressed: (){}
            )
          ],
        ),

        body:
        Builder(
            builder: (context) {
              return GestureDetector(
                onTap: (){
                  FocusScope.of(context).unfocus();
                },
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(padding: EdgeInsets.only(top: 50)),
                      Center(
                        child: Image(image: AssetImage('image/chef.gif'),
                          width: 170,
                          height: 190,
                        ),
                      ),

                      Form(
                          child: Theme(
                              data: ThemeData(
                              primaryColor: Colors.teal,
                              inputDecorationTheme: InputDecorationTheme(
                              labelStyle: TextStyle(
                                  color: Colors.teal,
                                  fontSize: 15
                              ),
                          ),
                      ),
                          child: Container(
                            padding: EdgeInsets.all(40),
                            child: Column(
                              children: [
                                if(emailField)
                                TextField(
                                  key: ValueKey(1),
                                  autofocus: true,
                                  decoration: InputDecoration(
                                    labelText: 'Enter Dice',
                                  ),
                                  keyboardType: TextInputType.emailAddress,
                                ),

                                TextField(
                                  key: ValueKey(2),
                                  //controller: controller2,
                                  decoration: InputDecoration(
                                    labelText: 'Enter password',
                                  ),
                                  keyboardType: TextInputType.text,
                                  obscureText: true,
                                ),
                                SizedBox(height: 40,),
                                ButtonTheme(
                                  minWidth: 100,
                                  height: 50,
                                  child: ElevatedButton(onPressed: (){


                                    setState(() {
                                      emailField = false;
                                    });
                                    //원래는 로그인 기능인데 플루터 key(위젯식별) 학습때문에 주석해놓음,
                                    /*if(controller.text == 'dice' && controller2.text == '1234'){
                                      Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) => Dice() ));
                                    }else if(controller.text == 'dice' && controller2.text != '1234'){
                                      showSnackBar2(context);

                                    }else if(controller.text != 'dice' && controller2.text == '1234'){
                                      showSnackBar3(context);

                                    }else{
                                      showSnackBar(context);
                                    }*/


                                  }, child: Icon(
                                    Icons.visibility_off,
                                    color: Colors.white,
                                    size: 35,
                                  ),
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.purple
                                    ),
                                  ),
                                )
                              ],
                            ),
                          )))
                    ],
                  ),
                ),
              );
            }

        )

    );
  }
}
void showSnackBar(BuildContext context){

  ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('로그인 정보 틀렸삼',
        textAlign: TextAlign.center,
      ),
      duration: Duration(seconds: 2),
        backgroundColor: Colors.blue,
      )
  );
}

void showSnackBar2(BuildContext context){

  ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('비밀번호 다시 확인하셈',
        textAlign: TextAlign.center,
      ),
        duration: Duration(seconds: 2),
        backgroundColor: Colors.blue,
      )
  );
}

void showSnackBar3(BuildContext context){

  ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('dice 정보를 다시 확인하셈',
        textAlign: TextAlign.center,
      ),
        duration: Duration(seconds: 2),
        backgroundColor: Colors.blue,
      )
  );
}