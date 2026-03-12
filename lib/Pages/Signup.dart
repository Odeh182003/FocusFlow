import 'package:flutter/material.dart';
import 'package:focusflow/Pages/Login.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

//import 'package:supabase_flutter/supabase_flutter.dart';
class Signup extends StatefulWidget {
  const Signup({Key? key}) : super(key: key);
  @override
  _SignupState createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  TextEditingController usernameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final supabase = Supabase.instance.client;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF4A148C),
              Color.fromARGB(255, 3, 54, 84),
              Color.fromARGB(255, 0, 26, 41),
              Colors.black,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Container(
            width: 400,
            height: 350,
            decoration: BoxDecoration(
              color: const Color.fromARGB(196, 24, 70, 108),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(1),
                  spreadRadius: 5,
                  blurRadius: 5,
                  offset: Offset(10, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Welcome to Task Manager! Sign Up Here",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
                SizedBox(height: 20),
                TextField(
                  style: TextStyle(color: Colors.white),
                  controller: usernameController,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.only(left: 15),
                    hintStyle: TextStyle(color: Colors.white),
                    label: Text(
                      "Username",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    prefix: Padding(
                      padding: EdgeInsets.only(left: 10),
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
                Padding(padding: EdgeInsets.only(top: 10)),
                TextField(
                  controller: emailController,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.only(left: 15),
                    hintStyle: TextStyle(color: Colors.white),
                    label: Text(
                      "Email",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    prefix: Padding(
                      padding: EdgeInsets.only(left: 10),
                      child: Icon(Icons.email, color: Colors.white),
                    ),
                    focusColor: Colors.white,
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
                // SizedBox(height: 20),
                Padding(padding: EdgeInsets.only(top: 10)),
                //   Padding(padding: EdgeInsets.only(left: 10)),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.only(left: 15),
                    hintStyle: TextStyle(color: Colors.white),
                    label: Text(
                      "Password",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    prefix: Padding(
                      padding: EdgeInsets.only(left: 10),
                      child: Icon(Icons.lock, color: Colors.white),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account? ",
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Login()),
                      ),
                      child: Text(
                        "Login",
                        style: TextStyle(
                          color: Colors.lightBlueAccent,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20),
                //  Padding(padding: EdgeInsets.only(top: 35)),
                ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all<Color>(
                      Color.fromARGB(196, 24, 70, 108),
                    ),
                  ),
                  onPressed: () => {
                    // // Handle signup logic here
                    // if (passwordController.text.length < 6)
                    //   {
                    //     Text(
                    //       'Password must be at least 6 characters long.',
                    //       style: TextStyle(color: Colors.red, fontSize: 16),
                    //     ),
                    //   }
                    // else
                    //   {signUp()},
                    signUp(),
                  },
                  child: Text(
                    "Sign up",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> signUp() async {
    final username = usernameController.text;
    final email = emailController.text;
    final password = passwordController.text;

    try {
      final response = await supabase.auth.signUp(
        email: email,
        password: password,
      );
      if (response.user != null) {
        print('User signed up: ${response.user!.id}');
        final userId = response.user!.id;
        await Supabase.instance.client.from('users').insert({
          'userid': userId,
          'username': username,
          'email': email,
          'password': password,
        }).maybeSingle();
      } else {
        print('Sign up failed: ${response}');
      }
    } catch (e) {
      print('Error signing up: $e');
    }
  }
}
