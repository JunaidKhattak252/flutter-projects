import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('images/logo.png', height: 50, width: 50),
                SizedBox(width: 10),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Maintenance",
                      style: TextStyle(
                        fontSize: 20,
                        fontFamily: 'rubik_medium',
                      ),
                    ),

                    Text(
                      "Box",
                      style: TextStyle(
                        fontSize: 20,
                        fontFamily: 'rubik_medium',
                        color: Colors.deepOrange,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: 20),
            Text(
              "Login",
              style: TextStyle(fontSize: 20, fontFamily: 'rubik_medium'),
            ),

            SizedBox(height: 10),

            Text(
              "Lorem ipsum dolor sit amet,\nconsectetur adipiscing edit",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, fontFamily: 'rubik_regular'),
            ),

            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: TextFormField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: "Email",
                  prefixIcon: Icon(Icons.email),
                  fillColor: Colors.grey.shade200,
                  filled: true,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: TextFormField(
                keyboardType: TextInputType.visiblePassword,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Password",
                  prefixIcon: Icon(Icons.password),
                  suffixIcon: Icon(Icons.visibility_off),

                  fillColor: Colors.grey.shade200,
                  filled: true,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 20),
                  child: Text(
                    "Forgot password?",
                    style: TextStyle(fontSize: 15, fontFamily: 'rubik_regular'),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),
            Container(
              height: 50,
              width: 300,
              decoration: BoxDecoration(
                color: Colors.deepOrange,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  "Log in",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'rubik_medium',
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Don't have an account?",
                  style: TextStyle(fontSize: 15, fontFamily: 'rubik_regular'),
                ),
                Text(
                  "Sign up",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.orange.shade900,
                    fontFamily: 'rubik_medium',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
