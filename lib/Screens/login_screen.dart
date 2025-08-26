import 'dart:convert';

import 'package:auth_app/Services/auth_services.dart';
import 'package:auth_app/Services/globals.dart';
import 'package:auth_app/rounded_button.dart';
import 'package:auth_app/Screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // ignore: unused_field
  String _email='';
  String _password='';
  
  loginPressed() async {
    if(_email.isNotEmpty && _password.isNotEmpty){
      http.Response response = await AuthServices.login(_email, _password);
      Map responseMap = jsonDecode(response.body);
      if (response.statusCode == 200) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (BuildContext context) => const Homescreen(),
          )
        );
      } else{
        errorSnackBar(context, responseMap.values.first);
      }
    }
    else{
      errorSnackBar(context, 'Enter all required fields');
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black45,
        centerTitle: true,
        elevation: 0,
        title: const Text(
          'Log In',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(
              height: 20,
            ),
            TextField(
              decoration: const InputDecoration(
                hintText: 'Enter your Email', 
              ),
              onChanged: (value){
                _email =value;
              },
            ),
            const SizedBox(
              height: 30,
            ),
            TextField(
              obscureText: true,
              decoration: const InputDecoration(
                hintText: 'Enter your password', 
              ),
              onChanged: (value){
                _password =value;
              },
            ),
            const SizedBox(
              height: 30,
            ),
            RoundedButton(
              btnText: 'Log In',
              onBtnPressed: ()=>loginPressed(),
            ),
          ],
        ),
      ),
    );
  }
}