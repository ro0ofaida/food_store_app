import 'package:flutter/material.dart';
import 'package:flutter_project1/nav.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "Sign Up",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w400,
            color: Color(0xffFF5E00),
          ),
        ),
        centerTitle: true,
        leading: Icon(
          Icons.arrow_back_ios_new_rounded,
          color: Color(0xffFF5E00),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 20),
                Image.asset("images/img3.png", width: 300, height: 300),
                SizedBox(height: 13),
                Text(
                  'Please enter your information to\n create an account.',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff6D3805),
                  ),
                ),
                SizedBox(height: 30),
                TextFormField(
                  decoration: InputDecoration(
                    filled: true,
                    hintText: "Email",
                    fillColor: Color(0xffF3F3F3),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffF3F3F3)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffFF5E00)),
                    ),
                  ),
                ),
                SizedBox(height: 18),
                TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(
                    filled: true,
                    suffixIcon: Icon(
                      Icons.visibility_outlined,
                      color: Color(0xffFF5E00),
                    ),
                    hintText: "Password",
                    fillColor: Color(0xffF3F3F3),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffFF5E00)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffF3F3F3)),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(
                    filled: true,
                    suffixIcon: Icon(
                      Icons.visibility_outlined,
                      color: Color(0xffFF5E00),
                    ),
                    hintText: "Confirm Password",
                    fillColor: Color(0xffF3F3F3),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffFF5E00)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffF3F3F3)),
                    ),
                  ),
                ),
                SizedBox(height: 40),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MainScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xffFF5E00),
                    fixedSize: Size.fromHeight(50),
                  ),
                  child: Text(
                    'Sign up',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}




///===========1- write st and choose stless===============done
///=========2- before class write im /// ma  done
///======== 3- return Scaffold ==================================
///=========4- pass name of screen to home in main===========