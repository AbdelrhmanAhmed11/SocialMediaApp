import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:socialmedia_app/providers/authProvider.dart';
import 'package:socialmedia_app/screens/postscreen.dart';
import 'package:socialmedia_app/screens/signupscreen.dart';

// ignore: must_be_immutable
class Loginscreen extends StatelessWidget {
  Loginscreen({super.key});
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login-Page"),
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
                      obscureText: true,
                      controller: passwordController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: "Password",
                        hintText: "Abc@123",
                      ),
                    ),
                    SizedBox(height: 20),
                    Consumer<Authprovider>(
                      builder: (context, value, child) {
                        if (!value.isLoading) {
                          return ElevatedButton(
                            onPressed: () async {
                              await value.login(
                                emailController.text,
                                passwordController.text,
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("${value.loginmodel?.message}"),
                                ),
                              );
                              Navigator.push(context, MaterialPageRoute(builder: (context) => Postscreen()));
                            },
                            child: Text("Login"),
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
                      Text("Dont Have an account?"),
                      TextButton(onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Signupscreen()));
                      }, child: Text("SignUp"))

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
