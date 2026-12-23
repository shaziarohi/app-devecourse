import 'package:flutter/material.dart';
import 'package:mobileapp/log.dart';
class Login extends StatelessWidget {
  const Login({super.key});
 final email=emailController
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFormField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey,
                labelText: 'email',
                hintText: 'enter your email',
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            SizedBox(height: 5),
            TextFormField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey,
                labelText: 'password',
                hintText: 'enter your password',
                prefixIcon: Icon(Icons.password),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(9),
                ),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
