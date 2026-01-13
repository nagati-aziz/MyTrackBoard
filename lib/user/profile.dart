import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart' hide ModalBottomSheetRoute;
import 'package:iconly/iconly.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:todo_app/logins/login_page.dart';

import 'edit_profile.dart';

class Profile extends StatefulWidget {
  const Profile({Key? key, this.tasksCount}) : super(key: key);
  final tasksCount;

  @override
  _ProfileState createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final fullnameController = TextEditingController();
  final emailController = TextEditingController();
  Map<String, dynamic> data = {};

  @override
  void dispose() {
    fullnameController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    getData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          elevation: 0,
          foregroundColor: Colors.indigo,
          backgroundColor: Colors.white,
          title: Text("Profile"),
        ),
        body: FutureBuilder(
            future: getData(),
            builder: (context, snapshot) {
              return Container(
                color: const Color(0xfff8fcff),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 12,
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          border: Border.fromBorderSide(
                              BorderSide(color: Colors.blueAccent, width: 2)),
                          shape: BoxShape.circle,
                        ),
                        height: 100,
                        width: 100,
                        padding: const EdgeInsets.all(4),
                        child: const CircleAvatar(
                          child: Center(
                            child: Icon(
                              Icons.person,
                              size: 32,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      Text(
                        data['name'].toString(),
                        style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 22),
                      ),
                      const SizedBox(
                        height: 3,
                      ),
                      Text(
                        FirebaseAuth.instance.currentUser!.email.toString(),
                        style: const TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.w400,
                            fontSize: 16),
                      ),
                      const SizedBox(
                        height: 6,
                      ),
                      const Padding(
                        padding: EdgeInsets.only(left: 20, right: 20),
                        child: Divider(),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Column(
                            children: [
                              Text(
                                data['age'].toString(),
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16),
                              ),
                              SizedBox(
                                height: 3,
                              ),
                              Text(
                                'Age',
                                style: TextStyle(
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                widget.tasksCount.toString(),
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16),
                              ),
                              SizedBox(
                                height: 3,
                              ),
                              Text(
                                'Tasks',
                                style: TextStyle(
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                data['cin'].toString(),
                                style: const TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16),
                              ),
                              const SizedBox(
                                height: 3,
                              ),
                              const Text(
                                'CIN',
                                style: TextStyle(
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              children: [
                                InkWell(
                                  onTap: () {
                                    showBarModalBottomSheet(
                                        duration:
                                            const Duration(milliseconds: 300),
                                        expand: true,
                                        context: context,
                                        elevation: 0,
                                        builder: (context) => EditProfile(data: data,));
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.all(2),
                                    child: Container(
                                      decoration: const BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(20))),
                                      width: MediaQuery.of(context).size.width,
                                      height: 70,
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                const SizedBox(width: 16),
                                                Container(
                                                  height: 40,
                                                  width: 40,
                                                  decoration:
                                                      const BoxDecoration(
                                                          color:
                                                              Color(0xffecebff),
                                                          borderRadius:
                                                              BorderRadius.all(
                                                                  Radius
                                                                      .circular(
                                                                          10))),
                                                  child: const Center(
                                                      child: Icon(
                                                    IconlyBold.editSquare,
                                                    color: Color(0xff000000),
                                                    size: 22,
                                                  )),
                                                ),
                                                const SizedBox(
                                                  width: 20,
                                                ),
                                                Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: const [
                                                    Text("Edit Profile"),
                                                  ],
                                                )
                                              ],
                                            ),
                                          ),
                                          const Icon(
                                            Icons.arrow_forward_ios,
                                            size: 14,
                                          ),
                                          const SizedBox(
                                            width: 12,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                InkWell(
                                  onTap: () {
                                    FirebaseAuth.instance.signOut();
                                    Navigator.of(context).pushReplacement(
                                        MaterialPageRoute(
                                            builder: (v) => LoginPage()));
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.all(2),
                                    child: Container(
                                      decoration: const BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(20))),
                                      width: MediaQuery.of(context).size.width,
                                      height: 70,
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                const SizedBox(width: 16),
                                                Container(
                                                    height: 40,
                                                    width: 40,
                                                    decoration: const BoxDecoration(
                                                        color:
                                                            Color(0xffecebff),
                                                        borderRadius:
                                                            BorderRadius.all(
                                                                Radius.circular(
                                                                    10))),
                                                    child: const Center(
                                                        child: Icon(
                                                            IconlyBold.logout,
                                                            color: Color(
                                                                0xff000000),
                                                            size: 22))),
                                                const SizedBox(width: 20),
                                                Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: const [
                                                    Text("Logout"),
                                                  ],
                                                )
                                              ],
                                            ),
                                          ),
                                          const Icon(
                                            Icons.arrow_forward_ios,
                                            size: 14,
                                          ),
                                          const SizedBox(
                                            width: 12,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          decoration: const BoxDecoration(
                              color: Colors.white,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(42))),
                        ),
                      )
                    ],
                  ),
                ),
              );
            }));
  }

  Future<Map<String, dynamic>> getData() async {
    FirebaseDatabase.instance
        .ref()
        .child('Users')
        .child(FirebaseAuth.instance.currentUser!.uid)
        .get()
        .then((value) {
      if(mounted){
        setState(() {
          data = jsonDecode(jsonEncode(value.value));
        });
      }
      print(data['name']);
    });
    return data;
  }
}

class ProfileImage extends StatefulWidget {
  const ProfileImage({Key? key, this.title}) : super(key: key);

  final String? title;

  @override
  _ProfileImageState createState() => _ProfileImageState();
}

class _ProfileImageState extends State<ProfileImage> {
  Matrix4 matrix = Matrix4.identity();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
        ),
        body: Center(
          child: InteractiveViewer(
            boundaryMargin: const EdgeInsets.all(80),
            panEnabled: false,
            scaleEnabled: true,
            minScale: 1.0,
            maxScale: 2.2,
            child: Transform(
              transform: matrix,
              child: GestureDetector(
                onVerticalDragDown: (details) {
                  Navigator.of(context).pop();
                },
                child: Hero(
                    tag: "tag", child: Image.asset("assets/images/people.jpg")),
              ),
            ),
          ),
        ));
  }
}
