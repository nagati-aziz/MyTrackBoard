import 'dart:convert';

import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:todo_app/admin/all_tasks.dart';
import 'package:todo_app/config/routing.dart';
import 'package:todo_app/styles/colors.dart';

class TeamDetails extends StatefulWidget {
  const TeamDetails({Key? key, this.data, this.teamKey}) : super(key: key);
  final data;
  final teamKey;

  @override
  _TeamDetailsState createState() => _TeamDetailsState();
}

class _TeamDetailsState extends State<TeamDetails> {
  @override
  void initState() {
    usersCount();
    // TODO: implement initState
    super.initState();
  }

  String count = '0';

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0,
          foregroundColor: MyColors().primary,
          backgroundColor: Colors.white,
          title: const Text('Team Details'),
        ),
        body: Padding(
          padding: const EdgeInsets.only(top: 50, left: 8, right: 8),
          child: Container(
            color: Colors.white,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 10,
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
                                      IconlyBold.user_3,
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
                                        "Name",
                                        style: TextStyle(
                                            color: Colors.grey,
                                            fontFamily: 'steve'),
                                      ),
                                      FutureBuilder(builder: (conte, xt) {
                                        return Text(
                                          widget.data['name'],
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
                        Padding(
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
                                    IconlyBold.info_circle,
                                    color: Colors.blue,
                                    size: 22,
                                  )),
                                ),
                                const SizedBox(
                                  width: 20,
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Description",
                                      style: TextStyle(
                                          color: Colors.grey,
                                          fontFamily: 'steve'),
                                    ),
                                    FutureBuilder(builder: (conte, xt) {
                                      return Text(
                                        widget.data['description'],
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
                        InkWell(
                            onTap: () {},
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
                                                borderRadius: const BorderRadius.all(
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
                                                  "Users",
                                                  style: TextStyle(
                                                      color: Colors.grey,
                                                      fontFamily: 'steve'),
                                                ),
                                                FutureBuilder(
                                                    future: usersCount(),
                                                    builder: (conte, xt) {
                                                      return Text(
                                                        count,
                                                        style: const TextStyle(
                                                            color: Colors.black,
                                                            fontFamily: 'steve',
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
                                                      );
                                                    }),
                                              ])
                                        ])))),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              margin:
                                  const EdgeInsets.symmetric(vertical: 16.0),
                              child: ButtonTheme(
                                height: 50,
                                child: TextButton(
                                    onPressed: () async {
                                      showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return Dialog(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(22),
                                              ),
                                              elevation: 0,
                                              backgroundColor:
                                                  Colors.transparent,
                                              child: Stack(
                                                children: <Widget>[
                                                  Container(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            left: 8,
                                                            top: 25,
                                                            right: 8,
                                                            bottom: 8),
                                                    margin:
                                                        const EdgeInsets.only(
                                                            top: 22),
                                                    decoration: BoxDecoration(
                                                        shape:
                                                            BoxShape.rectangle,
                                                        color: Colors.white,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8),
                                                        boxShadow: const [
                                                          BoxShadow(
                                                              color:
                                                                  Colors.black,
                                                              offset:
                                                                  Offset(0, 10),
                                                              blurRadius: 10),
                                                        ]),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: <Widget>[
                                                        Text(
                                                          'Add User to team ' +
                                                              widget
                                                                  .data['name'],
                                                          style: const TextStyle(
                                                              fontSize: 22,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600),
                                                        ),
                                                        const SizedBox(
                                                          height: 15,
                                                        ),
                                                        SizedBox(
                                                            height: 200,
                                                            width:
                                                                MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .width,
                                                            child:
                                                                FirebaseAnimatedList(
                                                              query: FirebaseDatabase
                                                                  .instance
                                                                  .ref('Users'),
                                                              itemBuilder: (BuildContext
                                                                      context,
                                                                  DataSnapshot
                                                                      snapshot,
                                                                  Animation<
                                                                          double>
                                                                      animation,
                                                                  int index) {
                                                                Map<String,
                                                                        dynamic>
                                                                    data =
                                                                    jsonDecode(jsonEncode(
                                                                        snapshot
                                                                            .value));
                                                                return Column(
                                                                  children: [
                                                                    ListTile(
                                                                      onTap:
                                                                          () {
                                                                        final mydata =
                                                                            {
                                                                          "email":
                                                                              data['email'],
                                                                          "userid": snapshot
                                                                              .key
                                                                              .toString(),
                                                                          "date":
                                                                              DateTime.now().toString()
                                                                        };

                                                                        FirebaseDatabase
                                                                            .instance
                                                                            .ref('UsersTeams')
                                                                            .child(widget.teamKey.toString())
                                                                            .child(snapshot.key.toString())
                                                                            .set(mydata);

                                                                        FirebaseDatabase
                                                                            .instance
                                                                            .ref('UsersTeamKey')
                                                                            .child(snapshot.key.toString())
                                                                            .set(widget.teamKey);
                                                                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                                                                            content:
                                                                                Text('User Added')));
                                                                        Navigator.pop(
                                                                            context);
                                                                      },
                                                                      trailing:
                                                                          Padding(
                                                                        padding:
                                                                            const EdgeInsets.all(8.0),
                                                                        child:
                                                                            Text(
                                                                          data[
                                                                              'email'],
                                                                          style: const TextStyle(
                                                                              fontFamily: 'Schyler',
                                                                              fontWeight: FontWeight.bold),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    const Divider(
                                                                      color: Colors
                                                                          .black,
                                                                      height: 1,
                                                                    )
                                                                  ],
                                                                );
                                                              },
                                                            ))
                                                      ],
                                                    ),
                                                  ),
                                                  Positioned(
                                                    left: 100,
                                                    right: 100,
                                                    child: CircleAvatar(
                                                      backgroundColor:
                                                          MyColors().primary,
                                                      radius: 25,
                                                      child: const Center(
                                                        child: Icon(
                                                          Icons.add,
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          });
                                    },
                                    child: Text('Add Users',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall)),
                              ),
                              decoration: BoxDecoration(
                                color: MyColors().primary,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              width: MediaQuery.of(context).size.width - 80,
                            ),
                          ],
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

  Future<String> usersCount() async {
    FirebaseDatabase.instance
        .ref('UsersTeams')
        .child(widget.teamKey.toString())
        .get()
        .then((value) {
      if (value.value != null) {
        setState(() {
          count = value.children.length.toString();
        });
      }
    });
    return count;
  }
}
