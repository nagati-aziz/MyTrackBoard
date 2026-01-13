import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:progress_indicators/progress_indicators.dart';
import 'package:todo_app/styles/colors.dart';

class EditProfile extends StatefulWidget {
  EditProfile({Key? key, required this.data}) : super(key: key);
  Map<String, dynamic> data;

  @override
  _EditProfileState createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> with WidgetsBindingObserver {
  bool loading = false;
  bool loading1 = false;
  final GlobalKey<FormState> _key = GlobalKey();
  TextEditingController name = TextEditingController();
  TextEditingController cin = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController age = TextEditingController();

  @override
  void initState() {
    name.text = widget.data['name'];
    cin.text = widget.data['cin'];
    phone.text = widget.data['phone'];
    age.text = widget.data['age'];
    super.initState();
  }

  @override
  void dispose() {
    name.dispose();
    age.dispose();
    cin.dispose();
    phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Edit Profile',
              style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w700,
                  fontSize: 22),
            ),
            const SizedBox(
              height: 22,
            ),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text('Personal'),
            ),
            const SizedBox(
              height: 4,
            ),
            const SizedBox(
              height: 12,
            ),
            Container(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Form(
                      key: _key,
                      child: Column(
                        children: [
                          TextFormField(
                              textInputAction: TextInputAction.next,
                              controller: name,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter Full Name';
                                }
                                return null;
                              },
                              autofocus: false,
                              keyboardType: TextInputType.text,
                              decoration: InputDecoration(
                                hintText: 'Name',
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
                              ),
                              onSaved: (String? value) {}),
                          SizedBox(
                            height: 14,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width - 60,
                                child: TextFormField(
                                  controller: cin,
                                  onChanged: (value) {},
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
                                        borderRadius:
                                            BorderRadius.circular(12.0)),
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
                                    width:
                                        MediaQuery.of(context).size.width * .5 -
                                            40,
                                    child: TextFormField(
                                      controller: phone,
                                      onChanged: (value) {
                                        setState(() {});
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
                                        suffixIcon: Icon(
                                          Icons.phone,
                                          color: Colors.grey,
                                        ),
                                        hintText: 'Phone',
                                        contentPadding:
                                            const EdgeInsets.fromLTRB(
                                                20.0, 15.0, 20.0, 15.0),
                                        border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12.0)),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12.0),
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
                                    width:
                                        MediaQuery.of(context).size.width * .5 -
                                            40,
                                    child: TextFormField(
                                      controller: age,
                                      onChanged: (value) {
                                        setState(() {});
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
                                        contentPadding:
                                            const EdgeInsets.fromLTRB(
                                                20.0, 15.0, 20.0, 15.0),
                                        border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12.0)),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12.0),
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
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(
                          vertical: 16.0, horizontal: 30),
                      child: ButtonTheme(
                        height: 50,
                        child: TextButton(
                          onPressed: () async {
                            if (_key.currentState != null) {
                              if (_key.currentState!.validate()) {
                                setState(() {
                                  loading = true;
                                });
                                final user = FirebaseAuth.instance.currentUser;
                                if (user != null) {
                                  FirebaseDatabase.instance
                                      .ref('Users')
                                      .child(user.uid)
                                      .child('name')
                                      .set(name.text);
                                  FirebaseDatabase.instance
                                      .ref('Users')
                                      .child(user.uid)
                                      .child('cin')
                                      .set(cin.text);
                                  FirebaseDatabase.instance
                                      .ref('Users')
                                      .child(user.uid)
                                      .child('phone')
                                      .set(phone.text);

                                  FirebaseDatabase.instance
                                      .ref('Users')
                                      .child(user.uid)
                                      .child('age')
                                      .set(age.text);
                                }
                                  Navigator.pop(context);

                              }
                            }
                          },
                          child: loading
                              ? GlowingProgressIndicator(
                                  child: Center(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const Text(
                                          "Saving",
                                          style: TextStyle(color: Colors.white),
                                        ),
                                        JumpingDotsProgressIndicator(
                                          fontSize: 14,
                                          color: Colors.white,
                                        )
                                      ],
                                    ),
                                  ),
                                )
                              : const Text('Save',
                                  style: TextStyle(color: Colors.white)),
                        ),
                      ),
                      decoration: BoxDecoration(
                        color: MyColors().primary,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      width: MediaQuery.of(context).size.width - 80,
                    ),
                  ],
                ),
              ),
              decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(22))),
            ),
            const SizedBox(
              height: 12,
            ),
            const SizedBox(
              height: 12,
            ),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text('Security'),
            ),
            const SizedBox(
              height: 4,
            ),
            Container(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    InkWell(

                      child: Container(
                        decoration: const BoxDecoration(color: Colors.white),
                        width: MediaQuery.of(context).size.width,
                        child: Row(
                          children: [
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  const SizedBox(width: 16),
                                  Container(
                                    height: 40,
                                    width: 40,
                                    decoration: const BoxDecoration(
                                        color: Color(0xffecebff),
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(12))),
                                    child: const Center(
                                        child: Icon(
                                      IconlyBold.lock,
                                      color: Color(0xff000000),
                                      size: 22,
                                    )),
                                  ),
                                  const SizedBox(
                                    width: 20,
                                  ),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        "Password",
                                        style: TextStyle(
                                            color: Colors.black, fontSize: 15),
                                      ),
                                      FutureBuilder(
                                          builder: (context, snapshot) {
                                        return const Text('Update password',
                                            style: TextStyle(
                                                color: Colors.grey,
                                                fontSize: 13));
                                      }),
                                    ],
                                  )
                                ],
                              ),
                            ),
                            const SizedBox(
                              width: 12,
                            )
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(
                          vertical: 16.0, horizontal: 30),
                      child: ButtonTheme(
                        height: 50,
                        child: TextButton(
                          onPressed: ()  {
                            final user = FirebaseAuth.instance.currentUser;
                            if (user != null && user.email != null) {
                              FirebaseAuth.instance
                                  .sendPasswordResetEmail(email: user.email!)
                                  .then((value) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text(
                                            'Password reset link sent to your email address')));
                                Navigator.pop(context);
                              });
                            }
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Password reset link sent to your email address')));
                              Navigator.pop(context);
                            });
                          },
                          child: loading1
                              ? GlowingProgressIndicator(
                                  child: Center(
                                      child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                      const Text(
                                        "Sending Email",
                                        style: TextStyle(color: Colors.white),
                                      ),
                                      JumpingDotsProgressIndicator(
                                        fontSize: 14,
                                        color: Colors.white,
                                      )
                                    ])))
                              : const Text('Update Password',
                                  style: TextStyle(color: Colors.white)),
                        ),
                      ),
                      decoration: BoxDecoration(
                        color: MyColors().primary,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      width: MediaQuery.of(context).size.width - 80,
                    ),
                  ],
                ),
              ),
              decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(22))),
            ),
            const SizedBox(
              height: 12,
            ),
          ],
        ),
      ),
    );
  }

  String generateCode() {
    var rng = Random();
    var code = rng.nextInt(900000) + 100000;

    return code.toString();
  }
}
