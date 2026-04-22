import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';

class FrogetPasswordScreen extends StatefulWidget {
  const FrogetPasswordScreen({super.key});

  @override
  State<FrogetPasswordScreen> createState() => _FrogetPasswordScreenState();
}

class _FrogetPasswordScreenState extends State<FrogetPasswordScreen> {
  TextEditingController email = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  FirebaseAuth auth = FirebaseAuth.instance;
  bool loading = false;

  // RESET PASSWORD METHOD
  void resetPassword() async {
    setState(() {
      loading = true;
    });
    try {
      await auth.sendPasswordResetEmail(email: email.text.trim());
      Get.snackbar(
        'Email sent successfully',
        'reset password link sent to your email',
      );
    } catch (e) {
      Get.snackbar('Error', '$e');
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Forget Password'), centerTitle: true),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : Form(
              key: formkey,
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsetsGeometry.all(10),
                    child: TextFormField(
                      controller: email,
                      decoration: InputDecoration(
                        fillColor: Colors.grey[300],
                        filled: true,
                        hintText: 'Email',
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            width: 2,
                            color: Colors.grey[300]!,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            width: 2,
                            color: Colors.grey[800]!,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Enter your Email";
                        }
                        if (!value.contains('@')) {
                          return "Enter valid Email";
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: 10),
                  GestureDetector(
                    onTap: () {
                      if (formkey.currentState!.validate()) {
                        resetPassword();
                      }
                    },
                    child: Container(
                      margin: EdgeInsets.all(10),
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.purple,
                      ),
                      child: Center(
                        child: Text(
                          'Reset Password',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
