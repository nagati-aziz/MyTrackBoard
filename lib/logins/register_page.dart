import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:progress_indicators/progress_indicators.dart';

import '../styles/colors.dart';

class RegisterPage extends StatefulWidget {
  static String tag = 'login-page';

  @override
  State<StatefulWidget> createState() {
    return _RegisterPageState();
  }
}

class _RegisterPageState extends State<RegisterPage> {
  final GlobalKey<FormState> _key = GlobalKey();
  bool _obscureText = true;
  TextEditingController usernameController = TextEditingController();
  TextEditingController fullname = TextEditingController();
  TextEditingController cin = TextEditingController();
  TextEditingController age = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  bool loading = false;

  @override
  void dispose() {
    age.dispose();
    phone.dispose();
    usernameController.dispose();
    cin.dispose();
    fullname.dispose();
    confirmPasswordController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          foregroundColor: MyColors().primary,
          backgroundColor: Colors.white,
          elevation: 0,
        ),
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            children: [

              const SizedBox(
                height: 30,
              ),
              Form(
                key: _key,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: [
                          const SizedBox(width: 18),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text("Hello ",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge),
                                  Image.asset('assets/images/electricity.png')
                                ],
                              ),
                              const SizedBox(height: 16),
                              Text("Register",
                                  style: Theme.of(context).textTheme.bodyLarge),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 20.0),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: MediaQuery.of(context).size.width - 40,
                            child: TextFormField(
                              controller: usernameController,
                              onChanged: (value) {

                              },
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter Email';
                                }
                                return null;
                              },
                              keyboardType: TextInputType.emailAddress,
                              autofocus: false,
                              decoration: InputDecoration(
                                suffixIcon: Icon(
                                  Icons.email,
                                  color: Colors.grey,
                                ),
                                hintText: 'Email address',
                                contentPadding: const EdgeInsets.fromLTRB(
                                    20.0, 15.0, 20.0, 15.0),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.0)),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                  borderSide: const BorderSide(
                                      color: Colors.grey, width: 1.0),
                                ),
                              ),
                              onSaved: (String? value) {},
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20.0),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: MediaQuery.of(context).size.width - 40,
                            child: TextFormField(
                              controller: fullname,
                              onChanged: (value) {

                              },
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your name';
                                }
                                return null;
                              },
                              keyboardType: TextInputType.text,
                              autofocus: false,
                              decoration: InputDecoration(
                                suffixIcon:Icon(
                                  Icons.person,
                                  color: Colors.grey,
                                ),
                                hintText: 'Full Name',
                                contentPadding: const EdgeInsets.fromLTRB(
                                    20.0, 15.0, 20.0, 15.0),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.0)),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                  borderSide: const BorderSide(
                                      color: Colors.grey, width: 1.0),
                                ),
                              ),
                              onSaved: (String? value) {},
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20.0),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: MediaQuery.of(context).size.width - 40,
                            child: TextFormField(
                              controller: cin,
                              onChanged: (value) {

                              },
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your CIN';
                                }
                                return null;
                              },
                              keyboardType: TextInputType.number,
                              autofocus: false,
                              decoration: InputDecoration(
                                suffixIcon: Icon(
                                  Icons.numbers,
                                  color: Colors.grey,
                                ),
                                hintText: 'CIN',
                                contentPadding: const EdgeInsets.fromLTRB(
                                    20.0, 15.0, 20.0, 15.0),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.0)),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                  borderSide: const BorderSide(
                                      color: Colors.grey, width: 1.0),
                                ),
                              ),
                              onSaved: (String? value) {},
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20.0),


                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width*.5 - 40,
                                child: TextFormField(
                                  controller: phone,
                                  onChanged: (value) {
                                    setState(() {
                                    });
                                  },
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter Phone';
                                    }
                                    return null;
                                  },
                                  keyboardType: TextInputType.number,
                                  autofocus: false,
                                  decoration: InputDecoration(
                                    suffixIcon:Icon(
                                      Icons.phone,
                                      color: Colors.grey,
                                    ),
                                    hintText: 'Phone',
                                    contentPadding: const EdgeInsets.fromLTRB(
                                        20.0, 15.0, 20.0, 15.0),
                                    border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12.0)),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12.0),
                                      borderSide: const BorderSide(
                                          color: Colors.grey, width: 1.0),
                                    ),
                                  ),
                                  onSaved: (String? value) {},
                                ),
                              ),
                            ],
                          ),

                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width*.5 - 40,

                                child: TextFormField(
                                  controller: age,
                                  onChanged: (value) {
                                    setState(() {
                                    });
                                  },
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter Age';
                                    }
                                    return null;
                                  },
                                  keyboardType: TextInputType.number,
                                  autofocus: false,
                                  decoration: InputDecoration(
                                    suffixIcon: Icon(
                                      Icons.cake,
                                      color: Colors.grey,
                                    ),
                                    hintText: 'Age',
                                    contentPadding: const EdgeInsets.fromLTRB(
                                        20.0, 15.0, 20.0, 15.0),
                                    border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12.0)),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12.0),
                                      borderSide: const BorderSide(
                                          color: Colors.grey, width: 1.0),
                                    ),
                                  ),
                                  onSaved: (String? value) {},
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 20.0),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: MediaQuery.of(context).size.width - 40,
                            child: TextFormField(
                                controller: passwordController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter Password';
                                  }
                                  return null;
                                },
                                autofocus: false,
                                obscureText: _obscureText,
                                keyboardType: TextInputType.text,
                                decoration: InputDecoration(
                                  hintText: 'Password',
                                  contentPadding: const EdgeInsets.fromLTRB(
                                      20.0, 10.0, 20.0, 10.0),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.0),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.0),
                                    borderSide: const BorderSide(
                                        color: Colors.grey, width: 1.0),
                                  ),
                                  suffixIcon: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _obscureText = !_obscureText;
                                      });
                                    },
                                    child: Icon(
                                      _obscureText
                                          ? Icons.visibility
                                          : Icons.visibility_off,
                                      semanticLabel: _obscureText
                                          ? 'show password'
                                          : 'hide password',
                                    ),
                                  ),
                                ),
                                onSaved: (String? value) {}),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20.0),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: MediaQuery.of(context).size.width - 40,
                            child: TextFormField(
                                controller: confirmPasswordController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please Confirm Password';
                                  } else if (value.toString() !=
                                      confirmPasswordController.text) {
                                    return 'Please Confirm Password Correctly';
                                  }
                                  return null;
                                },
                                autofocus: false,
                                obscureText: _obscureText,
                                keyboardType: TextInputType.text,
                                decoration: InputDecoration(
                                  hintText: 'Confirm password',
                                  contentPadding: const EdgeInsets.fromLTRB(
                                      20.0, 10.0, 20.0, 10.0),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.0),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.0),
                                    borderSide: const BorderSide(
                                        color: Colors.grey, width: 1.0),
                                  ),
                                  suffixIcon: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _obscureText = !_obscureText;
                                      });
                                    },
                                    child: Icon(
                                      _obscureText
                                          ? Icons.visibility
                                          : Icons.visibility_off,
                                      semanticLabel: _obscureText
                                          ? 'show password'
                                          : 'hide password',
                                    ),
                                  ),
                                ),
                                onSaved: (String? value) {}),
                          ),
                        ],
                      ),




                      const SizedBox(height: 20.0),
                      Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                                margin: const EdgeInsets.symmetric(
                                    vertical: 16.0, horizontal: 30),
                                child: ButtonTheme(
                                    height: 50,
                                    child: TextButton(
                                        onPressed: () async {
                                          if (_key.currentState!.validate()) {
                                            setState(() {
                                              loading = true;
                                            });
                                            final user = FirebaseAuth.instance
                                                .createUserWithEmailAndPassword(
                                                    email:
                                                        usernameController.text,
                                                    password:
                                                        passwordController.text)
                                                .then((value) {
                                              Future.delayed(
                                                  const Duration(seconds: 1),
                                                  () {
                                                FirebaseDatabase.instance
                                                    .ref('Users')
                                                    .child(FirebaseAuth.instance
                                                        .currentUser!.uid)
                                                    .set({
                                                  "email":
                                                      usernameController.text,
                                                  "age":
                                                      age.text,
                                                  "phone":
                                                      phone.text,
                                                  "cin":
                                                      cin.text,
                                                  "name":
                                                      fullname.text,
                                                  "password":
                                                      passwordController.text,
                                                  "date":
                                                      DateTime.now().toString(),
                                                });
                                                FirebaseAuth
                                                    .instance.currentUser!
                                                    .sendEmailVerification();
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                        const SnackBar(
                                                  content: Text(
                                                      "A verification code sent to this emaill address, please login and then login."),
                                                  duration:
                                                      Duration(seconds: 3),
                                                ));
                                                Navigator.pop(context);
                                                setState(() {
                                                  loading = false;
                                                });
                                              });
                                            }).onError((error, stackTrace) {
                                              print(error);
                                              setState(() {
                                                loading = false;
                                              });
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(const SnackBar(
                                                      content: Text(
                                                          "Can't register using this email address")));
                                            });
                                          }
                                        },
                                        child: loading
                                            ? GlowingProgressIndicator(
                                                child: Center(
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Text("Loading",
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .titleSmall),
                                                      JumpingDotsProgressIndicator(
                                                        fontSize: 14,
                                                        color: Colors.white,
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              )
                                            : Text('Register',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleSmall))),
                                decoration: BoxDecoration(
                                  color: MyColors().primary,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                width: MediaQuery.of(context).size.width - 80)
                          ]),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Already have an account?"),
                          TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text('Login'))
                        ],
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
