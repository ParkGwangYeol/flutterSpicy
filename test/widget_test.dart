import 'dart:io';  //소켓이나 http 통신할때 필요

void main(){
  showData();
}

void showData() async{
  startTask();
  String account = await accessData();
  fetchData(account);
}

void startTask(){
  String info1 = "요청수행 시작";
  print(info1);
}

Future<String> accessData() async {

  String account = "";
  Duration time = Duration(seconds: 3);

  if(time.inSeconds > 2){
    await Future.delayed(time, (){ //비동기 , 언제 함수가 끝날지 지정해줄수있음.
      account = "8500만원";
      print(account);
    });
  }else{
    String account = "데이터 가져옴";
    print(account);
  }
  return account;
}

void fetchData(String account){
  String info3 = "잔액은 $account 이다.";
  print(info3);
}