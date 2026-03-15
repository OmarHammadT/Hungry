// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry/Constants/colors.dart';
import 'package:hungry/Pages/root.dart';
import 'package:hungry/Widgets/text_field.dart';
import 'package:hungry/Widgets/text_widget.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  TextEditingController namecontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passcontroller = TextEditingController();
  TextEditingController confirmpasscontroller = TextEditingController();
  bool isRegister = false;
  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  void clear() {
    namecontroller.clear();
    emailcontroller.clear();
    passcontroller.clear();
    confirmpasscontroller.clear();
  }

  @override
  void dispose() {
    namecontroller.dispose();
    emailcontroller.dispose();
    passcontroller.dispose();
    confirmpasscontroller.dispose();
    super.dispose();
  }

  showSnackbar(message, color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text(message),
        backgroundColor: color,
      ),
    );
  }

  handleSubmit() async {
    if (formkey.currentState!.validate()) {
      if (isRegister) {
        if (passcontroller.text != confirmpasscontroller.text) {
          showSnackbar("Passwords do not match", Colors.red);
        } else {
          try {
            await FirebaseAuth.instance.createUserWithEmailAndPassword(
              email: emailcontroller.text.trim(),
              password: passcontroller.text.trim(),
            ).then((user){
              user.user!.updateDisplayName(namecontroller.text.trim());
            });

            showSnackbar("Account created successfully", Colors.green);
            Navigator.of(
              context,
            ).pushReplacement(MaterialPageRoute(builder: (context) => Root()));
          } on FirebaseAuthException catch (e) {
            if (e.code == 'weak-password') {
              showSnackbar('The password provided is too weak.', Colors.red);
            } else if (e.code == 'email-already-in-use') {
              showSnackbar(
                'The account already exists for that email.',
                Colors.red,
              );
            }
          } catch (e) {
            showSnackbar(e.toString(), Colors.red);
          }
        }
      } else {
        try {
          await FirebaseAuth.instance.signInWithEmailAndPassword(
            email: emailcontroller.text.trim(),
            password: passcontroller.text.trim(),
          );
          Navigator.of(
            context,
          ).pushReplacement(MaterialPageRoute(builder: (context) => Root()));
        } on FirebaseAuthException catch (e) {
          if (e.code == 'user-not-found') {
            showSnackbar('No user found for that email.', Colors.red);
          } else if (e.code == 'wrong-password') {
            showSnackbar('Wrong password provided for that user.', Colors.red);
          } else {
            showSnackbar(e.toString(), Colors.red);
          }
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: Center(
          child: Form(
            key: formkey,
            child: Column(
              children: [
                Gap(130),
                SvgPicture.asset(
                  'lib/Assets/Logo.svg',
                  color: AppColors.primary,
                ),
                Gap(10),
                CustomText(
                  text: 'Discover FastFood Restaurants With Hungry',
                  color: AppColors.primary,
                  size: 13,
                  weight: FontWeight.w500,
                ),
                Gap(90),
                Flexible(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15.0),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(15),
                        topRight: Radius.circular(15),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Column(
                            children: [
                              Gap(20),
                              if (isRegister)
                                CustomTextField(
                                  controller: namecontroller,
                                  isPass: false,
                                  label: 'Name',
                                  preicon: CupertinoIcons.person,
                                  fillColor: Colors.white.withOpacity(0.1),
                                ),
                              Gap(30),
                              CustomTextField(
                                controller: emailcontroller,
                                isPass: false,
                                label: "Email Address",
                                preicon: CupertinoIcons.mail,
                                fillColor: Colors.white.withOpacity(0.1),
                              ),
                              Gap(30),
                              CustomTextField(
                                controller: passcontroller,
                                isPass: true,
                                label: "Password",
                                preicon: CupertinoIcons.lock,
                                fillColor: Colors.white.withOpacity(0.1),
                              ),
                              Gap(30),
                              if (isRegister)
                                CustomTextField(
                                  controller: confirmpasscontroller,
                                  isPass: true,
                                  label: "Confirm Password",
                                  preicon: CupertinoIcons.lock,
                                  fillColor: Colors.white.withOpacity(0.1),
                                ),
                            ],
                          ),
                          Gap(30),
                          GestureDetector(
                            onTap: () => handleSubmit(),
                            child: Container(
                              height: 50,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Center(
                                child: CustomText(
                                  text: isRegister ? "Sign Up" : "Login",
                                  color: AppColors.primary,
                                  size: 18,
                                  weight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          Gap(20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CustomText(
                                text: isRegister
                                    ? "Already have an account? "
                                    : "Don't have an account? ",
                                color: Colors.white,
                                size: 13,
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    clear();
                                    isRegister = !isRegister;
                                  });
                                },
                                child: CustomText(
                                  text: isRegister ? "Login" : "Sign Up",
                                  color: Colors.white,
                                  size: 13,
                                  weight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Gap(100),
                        ],
                      ),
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
