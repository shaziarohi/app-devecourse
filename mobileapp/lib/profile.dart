import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile(this.password, this.email, {super.key});
  final String password;
  final String email;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('profile')),
      body: Center(child: Text("this is profile")),
    );
  }
}
