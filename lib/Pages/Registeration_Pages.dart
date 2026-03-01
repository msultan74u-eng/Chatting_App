import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:regiseration_app/Pages/Forget_Page.dart';
import 'package:regiseration_app/Pages/LogIn_Page.dart';

import '../Services_Methods/Srevices.dart';
import '../Widgets/Custom_Text_Field_Widgets.dart';
import '../Widgets/Divider_Widgets.dart';
import 'Chating_Page.dart';

class RegisterPages extends StatefulWidget {
  RegisterPages({super.key});

  static String id = 'RegisterPage';

  @override
  State<RegisterPages> createState() => _RegisterPagesState();
}

class _RegisterPagesState extends State<RegisterPages> {
  bool isChecked = false;

  String? emailregister;

  String? passregister;

  bool isLoading = false;

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Services services = Services();

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        body: Center(
          child: Form(
            key: formKey,
            child: ListView(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      child: Image.asset('assets/images/let.png'),
                    ),

                    Text(
                      'Welcome Back',
                      style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                    ),
                    Container(
                      margin: EdgeInsets.fromLTRB(12, 20, 12, 12),
                      height: 60,
                      decoration: BoxDecoration(
                        border: Border.fromBorderSide(
                          BorderSide(width: 1, color: Colors.indigoAccent),
                        ),
                        borderRadius: BorderRadius.circular(6),

                        // color:  Colors.blue
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/images/google.png',
                            width: 30,
                            height: 30,
                          ),
                          SizedBox(width: 10),
                          Text(
                            'Sign up with Google',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color: Colors.blue,
                            thickness: 1,
                            indent: 50,
                            endIndent: 12,
                          ),
                        ),
                        Text('Or Sign In with'),
                        Expanded(
                          child: Divider(
                            color: Colors.blue,
                            thickness: 1,
                            indent: 12,
                            endIndent: 50,
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(10, 20, 0, 0),
                      child: Row(children: [Text('Email address')]),
                    ),
                    CustomTextFieldWidgets(
                      hint: 'Sultan@gmail.com',
                      onChanged: (value) {
                        emailregister = value;
                      },
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(10, 20, 0, 0),
                      child: Row(children: [Text('Password')]),
                    ),
                    CustomTextFieldWidgets(
                      hint: '********',
                      onChanged: (value) {
                        passregister = value;
                      },
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 20,
                      ),
                      child: Row(
                        children: [
                          DividerWidgets(color: Colors.blue),
                          DividerWidgets(color: Colors.blue),
                          DividerWidgets(color: Colors.blue),
                          DividerWidgets(color: Colors.grey),
                          DividerWidgets(color: Colors.grey),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, ForgetPage.id);
                          },
                          child: Text(
                            'Forget Password?',
                            style: TextStyle(color: Colors.indigoAccent),
                          ),
                        ),
                        SizedBox(width: 12),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Checkbox(
                          value: isChecked,
                          onChanged: (value) => isChecked,
                        ),
                        Text('Keep me'),
                        Text(
                          ' LogIn',
                          style: TextStyle(
                            color: Colors.indigoAccent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 20,
                      ),

                      child: ElevatedButton(
                        onPressed: () async {
                          if (formKey.currentState!.validate()) {
                            isLoading = true;
                            formKey.currentState!.save();
                            setState(() {});
                            try {


                              // await FirebaseAuth.instance
                              //     .createUserWithEmailAndPassword(
                              //       email: emailregister!,
                              //       password: passregister!,
                              //     );

                              await services.registerUser(context, emailregister!, passregister!,);
                              services.showSnack(context, 'Successfully Registered');
                              Navigator.pushNamed(context, ChattingPage.id,arguments: emailregister);


                            } on FirebaseException catch (e) {
                              if (e.code == 'weak-password') {
                                services.showSnack(
                                  context,
                                  'The password provided is too weak.',
                                );
                              } else if (e.code == 'email-already-in-use') {
                                services.showSnack(
                                  context,
                                  'The account already exists for that email.',
                                );
                              } else {
                                services.showSnack(context, e.toString());
                              }
                            } catch (e) {
                              services.showSnack(context, 'Something went wrong');
                            }
                            isLoading = false;
                            setState(() {});
                          } else {}
                        },
                        child: Text('Register', style: TextStyle(fontSize: 28)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigoAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          minimumSize: Size(double.infinity, 60),
                        ),
                      ),
                    ),
                    Divider(
                      color: Colors.blueGrey,
                      thickness: 0.5,
                      indent: 80,
                      endIndent: 80,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Don\'t have an account?'),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, LoginPage.id);
                          },
                          child: Text(
                            ' LogIn',
                            style: TextStyle(color: Colors.indigoAccent),
                          ),
                        ),
                      ],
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
