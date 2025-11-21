import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:socialmedia_app/providers/authProvider.dart';
import 'package:socialmedia_app/screens/loginscreen.dart' show Loginscreen;

// ignore: must_be_immutable
class Signupscreen extends StatelessWidget {
  Signupscreen({super.key});
  TextEditingController emailController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Signup-Page"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    Padding(padding: EdgeInsets.only(top: 30)),
                    TextFormField(
                      controller: emailController,
                      validator: (value) {
                        if (value == null ||
                            !value.contains('@') ||
                            !value.contains('.')) {
                          return "please enter valid email";
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: "Email",
                        hintText: "abc@gmail.com",
                      ),
                    ),
                    SizedBox(height: 30),
                    TextFormField(
                      controller: usernameController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: "username",
                        hintText: "enter your name",
                      ),
                    ),
                    SizedBox(height: 30,),
                    TextFormField(
                      obscureText: true,
                      controller: passwordController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: "Password",
                        hintText: "Abc@123",
                      ),
                    ),
                    SizedBox(height: 30,),
                    TextFormField(
                      obscureText: true,
                      controller: confirmPassController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: "Confirm Password",
                        hintText: "Enter the same password",
                      ),
                    ),
                    SizedBox(height: 20),
                    Consumer<Authprovider>(
                      builder: (context, value, child) {
                        if (!value.isLoading) {
                          return ElevatedButton(
                            onPressed: () async {
                              await value.signup(
                                emailController.text,
                                usernameController.text,
                                passwordController.text,
                                confirmPassController.text,
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("${value.signupmodel?.message}"),
                                ),
                              );
                              Navigator.push(context, MaterialPageRoute(builder: (context) => Loginscreen()));
                            },
                            child: Text("SignUp"),
                          );
                        }
                        else
                        {
                          return CircularProgressIndicator();
                        }
                      },
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                      Text("Already Have an account?"),
                      TextButton(onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Loginscreen()));
                      }, child: Text("Login")),

                    ],)
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
