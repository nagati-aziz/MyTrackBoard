import 'dart:convert';

import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/admin/team_details.dart';
import 'package:todo_app/config/routing.dart';
import 'package:todo_app/styles/colors.dart';
import 'package:iconly/iconly.dart';
import 'create_team.dart';

class TeamsPage extends StatefulWidget {
  const TeamsPage({Key? key}) : super(key: key);

  @override
  _TeamsPageState createState() => _TeamsPageState();
}

class _TeamsPageState extends State<TeamsPage> {
  final ref = FirebaseDatabase.instance.ref().child('Teams');
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: (){
            Navigator.of(context).push(Routing().createRoute(const CreateTeam()));
          }, icon: Icon(Icons.add,color: MyColors().primary,))
        ],
        foregroundColor: MyColors().primary,
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Teams'),
      ),
      body: FirebaseAnimatedList(
        query: ref,
        itemBuilder: (BuildContext context, DataSnapshot snapshot,
            Animation<double> animation, int index) {
          final json = snapshot.value;
          Map<String,dynamic> data = jsonDecode(jsonEncode(json));

          return InkWell(
              onTap: (){
                Navigator.of(context).push(Routing().createRoute(TeamDetails(data:data,teamKey:snapshot.key.toString())));
              },
              child: Padding(
                  padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                  child: Container(
                      decoration: const BoxDecoration(
                          color: Color(0xfff6f5f8),
                          borderRadius: BorderRadius.all(
                              Radius.circular(20))),
                      width: MediaQuery
                          .of(context)
                          .size
                          .width,
                      height: 100,
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const SizedBox(width: 16),
                            Container(
                              height: 40,
                              width: 40,
                              decoration: BoxDecoration(
                                  color: Colors.amber.withOpacity(0.2),
                                  borderRadius:const BorderRadius.all(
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
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    data['name'],
                                    style: const TextStyle(
                                        color: Colors.black,
                                        fontFamily: 'steve'),
                                  ),
                                  Text(
                                    data['description'],
                                    style: const TextStyle(
                                        color: Colors.grey,
                                        fontFamily: 'steve'),
                                  ),
                                  const SizedBox(height: 20,),
                                  Row(
                                    children: [
                                      const Text(
                                        'key:    ',
                                        style: TextStyle(
                                            color: Colors.grey,
                                            fontFamily: 'steve'),
                                      ),Text(
                                        snapshot.key!,
                                        style: const TextStyle(
                                            color: Colors.black,
                                            fontFamily: 'steve'),
                                      ),
                                    ],
                                  ),
                                ]
                            )
                          ]
                      )
                  )
              )
          );

        },
      ),
    ));
  }
}
