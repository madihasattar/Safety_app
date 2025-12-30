import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:madproject/Home.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  final FirebaseAuth _auth = FirebaseAuth.instance;
  bool isPasswordVisible = false;
  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();

  Future<void> loginUser() async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.text.trim(),
        password: password.text.trim(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login Successful")),
      );

      // TODO: Dashboard navigation

    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? "Login Failed")),
      );
    }
  }
  @override
  Widget build(BuildContext context) {


    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body:   Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/logo.png',
            height: 100,
          ),
          SizedBox(height: 10),

          Text(
            'Welcome Back',
            style: TextStyle(
              fontFamily: 'FontMain',
              color: Color(0xFF1565C0),
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'Login into your account',
            style: TextStyle(
              fontFamily: 'FontMain',
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
          SizedBox(height: 20),
          Padding(
              padding: const EdgeInsets.all(15),
              child: TextField(
                controller: name,
                decoration: InputDecoration(
                  hintText: "Enter your Name",
                  prefixIcon: const Icon(Icons.person, color: Color(0xFF1565C0)),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFF1565C0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: Color(0xFF1565C0),
                      width: 2,
                    ),
                  ),
                ),
              )
          ),
          Padding(
              padding: const EdgeInsets.all(15),
              child: TextField(
                controller: email,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  fillColor: Colors.blueGrey,
                  hintText: "Enter your Email",
                  prefixIcon: const Icon(Icons.person, color: Color(0xFF1565C0)),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFF1565C0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: Color(0xFF1565C0),
                      width: 2,
                    ),
                  ),
                ),
              )

          ),

          Padding(
            padding:EdgeInsets.all(15),
            child: TextField(
              controller: password,
              obscureText: !isPasswordVisible,
              decoration: InputDecoration(
                fillColor: Colors.blueGrey,
                hintText: "Enter your password",
                prefixIcon: const Icon(Icons.lock, color: Color(0xFF1565C0)),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      isPasswordVisible = !isPasswordVisible;
                    });
                  },
                  icon: Icon(
                    isPasswordVisible
                        ? Icons.visibility
                        : Icons.visibility_off,
                    color: Color(0xFF1565C0),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xFF1565C0)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Color(0xFF1565C0), // Same color or different if you want highlight
                    width: 2,                  // Slightly thicker to indicate focus
                  ),
                ),
              ),
            ),


          ),
          SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.all(15),
            child: ElevatedButton(
              onPressed: () {
                loginUser();
                Navigator.push(context, MaterialPageRoute(builder: (context)=> Homepage(name.text.toString())
                ));
              },
              style: ElevatedButton.styleFrom(


                backgroundColor: Color(0xFF1565C0),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 6,
              ),
              child: const Text(
                "Login",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

        ],
      ),

    ) ;
  }
}

