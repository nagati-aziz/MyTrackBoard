import 'dart:convert';

import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/styles/colors.dart';
import 'package:iconly/iconly.dart';

import 'package:firebase_auth/firebase_auth.dart';
class AllTasks extends StatefulWidget {
  const AllTasks({Key? key}) : super(key: key);

  @override
  _AllTasksState createState() => _AllTasksState();
}

class _AllTasksState extends State<AllTasks> {
  final ref = FirebaseDatabase.instance.ref('AllTasks');
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          appBar: AppBar(
            foregroundColor: MyColors().primary,
            backgroundColor: Colors.white,
            elevation: 0,
            title: const Text('All Tasks'),
          ),
          body: FirebaseAnimatedList(
            query: ref,
            itemBuilder: (BuildContext context, DataSnapshot snapshot,
                Animation<double> animation, int index) {
              final json = snapshot.value;
              Map<String,dynamic> data = jsonDecode(jsonEncode(json));
              print(snapshot.children.length);

              return InkWell(
                  onTap: (){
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
                                        Icons.task,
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
                                        data['name'].toString(),
                                        style: const TextStyle(
                                            color: Colors.black,
                                            fontFamily: 'steve'),
                                      ),
                                      Text(
                                        data['description'].toString(),
                                        style: const TextStyle(
                                            color: Colors.grey,
                                            fontFamily: 'steve'),
                                      ),
                                      const SizedBox(height: 20,),
                                      Row(
                                        children: [
                                          const Text(
                                            'status:    ',
                                            style: TextStyle(
                                                color: Colors.grey,
                                                fontFamily: 'steve'),
                                          ),Text(
                                            data['status'],
                                            style: const TextStyle(
                                                color: Colors.black,
                                                fontFamily: 'steve'),
                                          ),
                                          SizedBox(width: 80,),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: [
                                              InkWell(
                                                onTap: (){
                                                  FirebaseDatabase.instance
                                                      .ref('AllTasks')
                                                      .child(snapshot.key.toString()).remove();

                                                },
                                                child: Builder(builder: (BuildContext context) {
                                                  return  Container(
                                                    width: 40,
                                                    height: 40,
                                                    child: const Center(
                                                      child: Icon(Icons.delete,color: Colors.red,),
                                                    ),
                                                    decoration:  BoxDecoration(
                                                        color: Colors.red.withOpacity(0.2),
                                                        borderRadius:const BorderRadius.all(
                                                            Radius.circular(10))),
                                                  );
                                                },),
                                              ),
                                            ],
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
