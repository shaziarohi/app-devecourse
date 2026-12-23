import'package:flutter/material.dart
void main(){
runApp(
MaterialApp(
debugShowCheckedModeBanner:false,
home:LoginScreen(),
),
);
}
class LoginScreen extends StatelessWidget{
final emailController=TextEditingController();
final passwordController=TextEditingController();
@override
Widget build(BuildContext context){
return Scaffold(
appBar: AppBar(
title:Text("loginform"),
),
body:Padding(
padding: EdgeInsets.all(20),
child:Column(
children:[
TextField(
controller:emailController,
decoration:InputDecoration(
labelText:"email",
hintText:"enter your email",
border:OutlineInputBorder(),
),
),
SizedBox(height:20),
ElevatedButton(
onPressed:(){
String email=emailController.text;
String password=passwordController.text;
print(email);
print(password);
},
child:Text("login"),
),
],
),
),
);
}
}