import 'dart:convert';

import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/config/routing.dart';
import 'package:todo_app/styles/colors.dart';
import 'package:iconly/iconly.dart';

import 'create_task.dart';
import 'package:firebase_auth/firebase_auth.dart';
class MyTasks extends StatefulWidget {
  const MyTasks({Key? key}) : super(key: key);

  @override
  _MyTasksState createState() => _MyTasksState();
}

class _MyTasksState extends State<MyTasks> {
  final ref = FirebaseDatabase.instance.ref().child('AllTasks');
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          appBar: AppBar(
            actions: [
              IconButton(onPressed: (){
                Navigator.of(context).push(Routing().createRoute(const CreateTask()));
              }, icon: Icon(Icons.add,color: MyColors().primary,))
            ],
            foregroundColor: MyColors().primary,
            backgroundColor: Colors.white,
            elevation: 0,
            title: const Text('My Tasks'),
          ),
          body: FirebaseAnimatedList(
            query: ref,
            itemBuilder: (BuildContext context, DataSnapshot snapshot,
                Animation<double> animation, int index) {
              final json = snapshot.value;
              Map<String,dynamic> data = jsonDecode(jsonEncode(json));
              if(data['user']==FirebaseAuth.instance.currentUser?.uid){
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
                                  Row(
                                    children: [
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
                                              ],
                                            ),
                                          ]
                                      ),
                                      SizedBox(width: 60,),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          InkWell(
                                            onTap: (){
                                              final user = FirebaseAuth.instance.currentUser;
                                              if (user != null) {
                                                FirebaseDatabase.instance
                                                    .ref('Tasks')
                                                    .child(user.uid)
                                                    .child(snapshot.key.toString())
                                                    .child('status')
                                                    .set('Completed');
                                              }

                                              FirebaseDatabase.instance
                                                  .ref('AllTasks')
                                                  .child(snapshot.key.toString()).child('status')
                                                  .set('Completed');
                                            },
                                            child: Builder(builder: (BuildContext context) {
                                              if(data['status']=='pending'){
                                                return Container(
                                                  width: 40,
                                                  height: 40,
                                                  child: const Center(
                                                    child: Icon(Icons.check_circle,color: Colors.green,),
                                                  ),
                                                  decoration:  BoxDecoration(
                                                      color: Colors.green.withOpacity(0.2),
                                                      borderRadius:const BorderRadius.all(
                                                          Radius.circular(10))),
                                                );
                                              }else{
                                                return Container();
                                              }
                                            },),
                                          ),
                                          SizedBox(width: 8,),
                                          InkWell(
                                            onTap: (){
                                              final user = FirebaseAuth.instance.currentUser;
                                              if (user != null) {
                                                FirebaseDatabase.instance
                                                    .ref('Tasks')
                                                    .child(user.uid)
                                                    .child(snapshot.key.toString())
                                                    .remove();
                                              }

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
                                      )
                                    ],
                                  )
                                ]
                            )
                        )
                    )
                );

              }else{
                return Container();
              }


            },
          ),
        ));
  }
}
