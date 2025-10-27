import 'package:chat_app/components/my_button.dart';
import 'package:chat_app/components/my_textfield.dart';
import 'package:chat_app/services/auth/auth_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key, required this.onTap});

  // email and pw text controllers
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPswController = TextEditingController();

  //tap to go to login page
  final void Function()? onTap;

  // register method
  void register(BuildContext context) {
    //get auth service
    final _auth = AuthService();

    // passwords match -> create user
    if (_passwordController.text == _confirmPswController.text) {
      try {
        _auth.signUpwithEmailAndPassword(
          _emailController.text,
          _passwordController.text,
        );
      } catch (e) {
        showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text(e.toString()),
            )
        );
      }
    }
    // passwords don't match -> show error to user
    else{
      showDialog(
          context: context,
          builder: (context) =>const  AlertDialog(
            title: Text("Passwords don't match!"),
          )
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //logo
            Icon(
              Icons.message,
              size: 60,
              color: Theme.of(context).colorScheme.primary,
            ),
            SizedBox(height: 50),
            // welcome back message
            Text(
              "Lets create an account for you",
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontSize: 16,
              ),
            ),

            SizedBox(height: 25),

            // email textfield
            MyTextfield(
              focusNode: null,
              hintText: "Email",
              obscureText: false,
              controller: _emailController,
            ),

            SizedBox(height: 10),

            // ps textfield
            MyTextfield(
              focusNode: null,
              hintText: "Password",
              obscureText: true,
              controller: _passwordController,
            ),

            SizedBox(height: 10),

            // confirm pw textfield
            MyTextfield(
              focusNode: null,
              hintText: "Confirm password",
              obscureText: true,
              controller: _confirmPswController,
            ),

            SizedBox(height: 25),

            //login button
            MyButton(text: "Register", onTap: () => register(context),),

            SizedBox(height: 25),

            // register now
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account? ",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                GestureDetector(
                  onTap: onTap,
                  child: Text(
                    " Login now",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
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
