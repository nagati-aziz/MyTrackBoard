import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:todo_app/config/routing.dart';
import 'package:todo_app/user/profile.dart';
import 'package:todo_app/user/requests.dart';

import 'holidaysRequests.dart';
import 'my_tasks.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String tasksCount = '0';
  String tasksPendingCount = '0';
  String percentage = '0';
  String requests = '0';
  String holidayRequests = '0';
  String teamMembers = '0';
  String id = '0';

  @override
  void initState() {
    getPending();
    getTeamMembersCount();
    getHolidayRequests();
    getRequests();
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
                  Row(
                    children: [
                      Expanded(
                        child: const Padding(
                          padding: EdgeInsets.only(left: 16),
                          child: Text(
                            'Hello, There',
                            style: TextStyle(
                                fontFamily: 'ubuntu',
                                fontWeight: FontWeight.bold,
                                fontSize: 18),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: InkWell(
                          onTap: () {
                            Navigator.of(context).push(Routing()
                                .createRoute(Profile(tasksCount: tasksCount)));
                          },
                          child: const CircleAvatar(
                            radius: 24,
                            child: Center(
                                child: Icon(
                              Icons.person,
                              color: Colors.white,
                            )),
                          ),
                        ),
                      ),
                    ],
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
                        SizedBox(
                          height: 130,
                          child: Row(
                            children: [
                              Expanded(
                                child: Container(
                                  decoration: const BoxDecoration(
                                      color: Color(0xfff8f8fa),
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(12))),
                                  child: Row(
                                    children: [
                                      Column(
                                        children: [
                                          Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 16, top: 12),
                                              child: Container(
                                                  height: 35,
                                                  width: 35,
                                                  decoration: BoxDecoration(
                                                      color: Colors.amber
                                                          .withOpacity(0.2),
                                                      borderRadius:
                                                          const BorderRadius
                                                                  .all(
                                                              Radius.circular(
                                                                  10))),
                                                  child: const Center(
                                                      child: Icon(
                                                    Icons.pending,
                                                    color: Colors.amber,
                                                    size: 22,
                                                  )))),
                                          const Padding(
                                              padding: EdgeInsets.only(
                                                  left: 16, top: 12),
                                              child: Text(
                                                "Pending...",
                                                style: TextStyle(
                                                    color: Colors.black54,
                                                    fontWeight: FontWeight.w400,
                                                    fontFamily: 'steve'),
                                              )),
                                          FutureBuilder(
                                              future: getPending(),
                                              builder: (con, text) {
                                                return Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            left: 16, top: 12),
                                                    child: Text(
                                                      tasksPendingCount +
                                                          " Tasks",
                                                      style: const TextStyle(
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontFamily: 'steve'),
                                                    ));
                                              })
                                        ],
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(
                                width: 15,
                              ),
                              Expanded(
                                child: Container(
                                  decoration: const BoxDecoration(
                                      color: Color(0xfff8f8fa),
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(12))),
                                  child: Row(
                                    children: [
                                      Column(
                                        children: [
                                          Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 16, top: 12),
                                              child: Container(
                                                  height: 35,
                                                  width: 35,
                                                  decoration: BoxDecoration(
                                                      color: Colors.blue
                                                          .withOpacity(0.2),
                                                      borderRadius:
                                                          const BorderRadius
                                                                  .all(
                                                              Radius.circular(
                                                                  10))),
                                                  child: const Center(
                                                      child: Icon(
                                                    Icons.pending,
                                                    color: Colors.blue,
                                                    size: 22,
                                                  )))),
                                          const Padding(
                                              padding: EdgeInsets.only(
                                                  left: 16, top: 12),
                                              child: Text(
                                                "Finished",
                                                style: TextStyle(
                                                    color: Colors.black54,
                                                    fontWeight: FontWeight.w400,
                                                    fontFamily: 'steve'),
                                              )),
                                          FutureBuilder(
                                              future: getPending(),
                                              builder: (con, text) {
                                                return Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            left: 16, top: 12),
                                                    child: Text(
                                                      (int.parse(tasksCount) -
                                                                  int.parse(
                                                                      tasksPendingCount))
                                                              .toString() +
                                                          " Tasks",
                                                      style: const TextStyle(
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontFamily: 'steve'),
                                                    ));
                                              })
                                        ],
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.of(context)
                                .push(Routing().createRoute(const MyTasks()));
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
                                .push(Routing().createRoute(RequestsPage()));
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
                                        "Admin requests",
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
                            Navigator.of(context).push(Routing()
                                .createRoute(const HolidaysRequestsPage()));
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
                                        color: Colors.indigo.withOpacity(0.2),
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(10))),
                                    child: const Center(
                                        child: Icon(
                                      IconlyBold.calendar,
                                      color: Colors.indigo,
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
                                        "Holiday requests",
                                        style: TextStyle(
                                            color: Colors.grey,
                                            fontFamily: 'steve'),
                                      ),
                                      FutureBuilder(
                                          future: getHolidayRequests(),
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
    FirebaseDatabase.instance
        .ref('AllTasks')
        .onValue
        .listen((event) {
          tasksCount='0';
          Map<String,dynamic>data = {};
          for(var task in event.snapshot.children){
            data = jsonDecode(jsonEncode(task.value));
            final user = FirebaseAuth.instance.currentUser;
            if (user != null && data['user'] == user.uid) {
              if (mounted) {
                setState(() {
                  tasksCount = (int.parse(tasksCount)+1).toString();
                });
              }
            }
          }

    });
    return tasksCount;
  }

  Future<String> getRequests() async {
    FirebaseDatabase.instance.ref().child('Requests').onValue.listen((event) {
      Map<String, dynamic> data = {};
      requests = '0';

      for (var child in event.snapshot.children) {
        data = jsonDecode(jsonEncode(child.value));
        if (mounted) {
          final user = FirebaseAuth.instance.currentUser;
          if (user != null && data['by'] == user.uid) {
            setState(() {
              requests = (int.parse(requests.toString()) +1).toString();
            });
          }
        }
      }
    });
    return requests;
  }

  Future<String> getHolidayRequests() async {
    FirebaseDatabase.instance.ref().child('HolidaysRequests').onValue.listen((event) {
      Map<String, dynamic> data = {};
       holidayRequests = '0';
      for (var child in event.snapshot.children) {
        data = jsonDecode(jsonEncode(child.value));
        if (mounted) {
          final user = FirebaseAuth.instance.currentUser;
          if (user != null && data['by'] == user.uid) {
            print(data['by']);
            final user = FirebaseAuth.instance.currentUser;
            if (user != null) {
              print(user.uid);
            }
            setState(() {
              holidayRequests = (int.parse(holidayRequests.toString()) +1).toString();
            });
          }
        }
      }
    });
    return holidayRequests;
  }

  Future<String> getTeamMembersCount() async {
    FirebaseDatabase.instance
        .ref('UsersTeamKey')
        .child(FirebaseAuth.instance.currentUser?.uid ?? "")
        .get()
        .then((value) {
      if (value.value != null) {
        setState(() {
          id = value.value.toString();
        });
        FirebaseDatabase.instance
            .ref('UsersTeams')
            .child(id)
            .onValue
            .listen((event) {
          if (mounted) {
            setState(() {
              teamMembers = event.snapshot.children.length.toString();
            });
          }
        });
      }
    });
    return teamMembers;
  }

  Future<String> getPending() async {
    final ref = FirebaseDatabase.instance
        .ref('AllTasks');
    ref.onValue.listen((value) {
      if (value.snapshot.value != null) {
        tasksPendingCount = '0';
        for (var child in value.snapshot.children) {
          if (jsonDecode(jsonEncode(child.value))['status'].toString() ==
              'pending') {
            if (mounted) {
              setState(() {
                tasksPendingCount =
                    (int.parse(tasksPendingCount) + 1).toString();
              });
            }
          }
        }
      }
    });
    return tasksPendingCount;
  }
}
