import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:todo_app/admin/all_tasks.dart';
import 'package:todo_app/admin/users_request.dart';
import 'package:todo_app/config/routing.dart';

import 'holidays.dart';
import 'teams_page.dart';

class AdminPanel extends StatefulWidget {
  const AdminPanel({Key? key}) : super(key: key);

  @override
  _AdminPanelState createState() => _AdminPanelState();
}

class _AdminPanelState extends State<AdminPanel> {
  String tasksCount = '0';
  String tasksPendingCount = '0';
  String tasksFinishedCount = '0';
  String percentage = '0';
  String requests = '0';
  String holidayRequests = '0';
  String teamMembers = '0';
  String teams = '0';
  String id = '0';

  @override
  void initState() {

    getRequests();
    getTeamsCount();
    getHolidaysRequests();
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: null,
        body: Padding(
          padding: const EdgeInsets.only(top: 50, left: 8, right: 8),
          child: Container(
            color: Colors.white,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 16),
                    child: Text(
                      'Hello, Admin!',
                      style: TextStyle(
                          fontFamily: 'ubuntu',
                          fontWeight: FontWeight.bold,
                          fontSize: 18),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 16),
                    child: Text(
                      'Have a nice day!',
                      style: TextStyle(
                          fontFamily: 'ubuntu',
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: Color(0xff9da4ae)),
                    ),
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.fromLTRB(12, 5, 12, 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.of(context)
                                .push(Routing().createRoute(const AllTasks()));
                          },
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                            child: Container(
                              decoration: const BoxDecoration(
                                  color: Color(0xfff6f5f8),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20))),
                              width: MediaQuery.of(context).size.width,
                              height: 70,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  const SizedBox(width: 16),
                                  Container(
                                    height: 40,
                                    width: 40,
                                    decoration: BoxDecoration(
                                        color: Colors.green.withOpacity(0.2),
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(10))),
                                    child: const Center(
                                        child: Icon(
                                      Icons.task,
                                      color: Colors.green,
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
                                        "Tasks",
                                        style: TextStyle(
                                            color: Colors.grey,
                                            fontFamily: 'steve'),
                                      ),
                                      FutureBuilder(
                                          future: getAllTasks(),
                                          builder: (conte, xt) {
                                            return Text(
                                              tasksCount + ' Tasks',
                                              style: const TextStyle(
                                                  color: Colors.black,
                                                  fontFamily: 'steve',
                                                  fontWeight: FontWeight.bold),
                                            );
                                          }),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.of(context)
                                .push(Routing().createRoute(const UsersRequests()));
                          },
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                            child: Container(
                              decoration: const BoxDecoration(
                                  color: Color(0xfff6f5f8),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20))),
                              width: MediaQuery.of(context).size.width,
                              height: 70,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  const SizedBox(width: 16),
                                  Container(
                                    height: 40,
                                    width: 40,
                                    decoration: BoxDecoration(
                                        color: Colors.blue.withOpacity(0.2),
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(10))),
                                    child: const Center(
                                        child: Icon(
                                      IconlyBold.send,
                                      color: Colors.blue,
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
                                        "Users requests",
                                        style: TextStyle(
                                            color: Colors.grey,
                                            fontFamily: 'steve'),
                                      ),
                                      FutureBuilder(
                                          future: getRequests(),
                                          builder: (con, text) {
                                            return Text(
                                              requests + ' Requests',
                                              style: const TextStyle(
                                                  color: Colors.black,
                                                  fontFamily: 'steve',
                                                  fontWeight: FontWeight.bold),
                                            );
                                          }),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.of(context)
                                .push(Routing().createRoute( UsersHolidaysRequests()));
                          },
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                            child: Container(
                              decoration: const BoxDecoration(
                                  color: Color(0xfff6f5f8),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20))),
                              width: MediaQuery.of(context).size.width,
                              height: 70,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  const SizedBox(width: 16),
                                  Container(
                                    height: 40,
                                    width: 40,
                                    decoration: BoxDecoration(
                                        color: Colors.blue.withOpacity(0.2),
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(10))),
                                    child: const Center(
                                        child: Icon(
                                      IconlyBold.send,
                                      color: Colors.blue,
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
                                        "Users Holidays Requests",
                                        style: TextStyle(
                                            color: Colors.grey,
                                            fontFamily: 'steve'),
                                      ),
                                      FutureBuilder(
                                          future: getRequests(),
                                          builder: (con, text) {
                                            return Text(
                                              holidayRequests + ' Requests',
                                              style: const TextStyle(
                                                  color: Colors.black,
                                                  fontFamily: 'steve',
                                                  fontWeight: FontWeight.bold),
                                            );
                                          }),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                        InkWell(
                            onTap: () {
                              Navigator.of(context).push(
                                  Routing().createRoute(const TeamsPage()));
                            },
                            child: Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(0, 10, 0, 10),
                                child: Container(
                                    decoration: const BoxDecoration(
                                        color: Color(0xfff6f5f8),
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(20))),
                                    width: MediaQuery.of(context).size.width,
                                    height: 70,
                                    child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          const SizedBox(width: 16),
                                          Container(
                                            height: 40,
                                            width: 40,
                                            decoration: BoxDecoration(
                                                color: Colors.amber
                                                    .withOpacity(0.2),
                                                borderRadius:
                                                    const BorderRadius.all(
                                                        Radius.circular(10))),
                                            child: const Center(
                                                child: Icon(
                                              IconlyBold.user_3,
                                              color: Colors.amber,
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
                                              children: [
                                                const Text(
                                                  "Teams",
                                                  style: TextStyle(
                                                      color: Colors.grey,
                                                      fontFamily: 'steve'),
                                                ),
                                                FutureBuilder(
                                                    future: getTeamsCount(),
                                                    builder: (con, text) {
                                                      return Text(
                                                        teams + ' Teams',
                                                        style: const TextStyle(
                                                            color: Colors.black,
                                                            fontFamily: 'steve',
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
                                                      );
                                                    })
                                              ])
                                        ])))),
                        // InkWell(
                        //     onTap: () {},
                        //     child: Padding(
                        //         padding:
                        //             const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        //         child: Container(
                        //             decoration: const BoxDecoration(
                        //                 color: Color(0xfff6f5f8),
                        //                 borderRadius: BorderRadius.all(
                        //                     Radius.circular(20))),
                        //             width: MediaQuery.of(context).size.width,
                        //             height: 70,
                        //             child: Row(
                        //                 mainAxisAlignment:
                        //                     MainAxisAlignment.start,
                        //                 children: [
                        //                   const SizedBox(width: 16),
                        //                   Container(
                        //                     height: 40,
                        //                     width: 40,
                        //                     decoration: BoxDecoration(
                        //                         color: Colors.amber
                        //                             .withOpacity(0.2),
                        //                         borderRadius:
                        //                             const BorderRadius.all(
                        //                                 Radius.circular(10))),
                        //                     child: const Center(
                        //                         child: Icon(
                        //                       IconlyBold.send,
                        //                       color: Colors.amber,
                        //                       size: 22,
                        //                     )),
                        //                   ),
                        //                   const SizedBox(
                        //                     width: 20,
                        //                   ),
                        //                   Column(
                        //                       mainAxisAlignment:
                        //                           MainAxisAlignment.center,
                        //                       crossAxisAlignment:
                        //                           CrossAxisAlignment.start,
                        //                       children: const [
                        //                         Text(
                        //                           "Send Notification",
                        //                           style: TextStyle(
                        //                               color: Colors.black,
                        //                               fontFamily: 'steve'),
                        //                         )
                        //                       ])
                        //                 ])))),
                        InkWell(
                            onTap: () {
                              FirebaseAuth.instance.signOut();
                              Navigator.pop(context);
                            },
                            child: Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(0, 10, 0, 10),
                                child: Container(
                                    decoration: const BoxDecoration(
                                        color: Color(0xfff6f5f8),
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(20))),
                                    width: MediaQuery.of(context).size.width,
                                    height: 70,
                                    child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          const SizedBox(width: 16),
                                          Container(
                                            height: 40,
                                            width: 40,
                                            decoration: BoxDecoration(
                                                color:
                                                    Colors.red.withOpacity(0.2),
                                                borderRadius:
                                                    const BorderRadius.all(
                                                        Radius.circular(10))),
                                            child: const Center(
                                                child: Icon(
                                              IconlyBold.logout,
                                              color: Colors.red,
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
                                                Text(
                                                  "Logout",
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontFamily: 'steve'),
                                                )
                                              ])
                                        ])))),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<String> getAllTasks() async {
    FirebaseDatabase.instance.ref('AllTasks').onValue.listen((event) {
      if (mounted) {
        setState(() {
          tasksCount = event.snapshot.children.length.toString();
        });
      }
    });
    return tasksCount;
  }

  Future<String> getRequests() async {
    FirebaseDatabase.instance.ref('Requests').onValue.listen((event) {
      if(mounted){
        setState(() {
          requests = event.snapshot.children.length.toString();
        });
      }
    });
    return requests;
  }

  Future<String> getHolidaysRequests() async {
    FirebaseDatabase.instance.ref('HolidaysRequests').onValue.listen((event) {
      if(mounted){
        setState(() {
          holidayRequests = event.snapshot.children.length.toString();
        });
      }
    });
    return holidayRequests;
  }

  Future<String> getTeamsCount() async {
    FirebaseDatabase.instance.ref('Teams').onValue.listen((event) {
      if(mounted){
        setState(() {
          teams = event.snapshot.children.length.toString();
          print(event.snapshot.children.length.toString());
        });
      }
    });
    return teams;
  }

  Future<String> getTeamTasks() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      FirebaseDatabase.instance
          .ref('UsersTeamsId')
          .child(user.uid)
          .get()
          .then((value) {
        if (value.value != null) {
          if (mounted) {
            setState(() {
              id = value.value.toString();
            });
          }
          FirebaseDatabase.instance
              .ref('TeamTasks')
              .child(id)
              .onValue
              .listen((event) {
            if (mounted) {
              setState(() {
                requests = event.snapshot.children.length.toString();
              });
            }
          });
        }
      });
    }
    return requests;
  }

}
