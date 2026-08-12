import 'package:flutter/material.dart';
import 'package:flutter_project1/nav.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "Sign In",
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
                Image.asset("images/img2.png", width: 300, height: 300),
                SizedBox(height: 64),
                Text(
                  'Enter your Email and\npassword to access your account',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff6D3805),
                  ),
                ),
                SizedBox(height: 18),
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
                Text(
                  'Forget Password ',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Color(0xffFF5E00),
                  ),
                  textAlign: TextAlign.end,
                ),
                SizedBox(height: 32),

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
                    'Sign in',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: 13),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account? ",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                        color: Color(0xff7F4E1D),
                      ),
                    ),
                    SizedBox(width: 5),
                    Text(
                      'Sign Up',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Color(0xffFF5E00),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
