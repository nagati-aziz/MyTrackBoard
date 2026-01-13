import 'dart:convert';

import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:todo_app/styles/colors.dart';
import 'package:iconly/iconly.dart';

class MyTeam extends StatefulWidget {
  const MyTeam({Key? key, this.id}) : super(key: key);
  final id;
  @override
  _MyTeamState createState() => _MyTeamState();
}


class _MyTeamState extends State<MyTeam> {
  Map<String,dynamic> data ={};
  @override
  void initState() {
    getData();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final ref = FirebaseDatabase.instance.ref().child('UsersTeams').child(widget.id);


  return SafeArea(
        child: Scaffold(
          appBar: AppBar(
            actions: const [
            ],
            foregroundColor: MyColors().primary,
            backgroundColor: Colors.white,
            elevation: 0,
            title: const Text('My Team'),
          ),
          body: Column(
            children: [
              const SizedBox(height: 20,),
              Row(
                children: const [
                  SizedBox(width: 24,),
                  Text('Team Details',style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 22
                  ),),
                ],
              ),
              FutureBuilder(
                future: getData(),
                builder: (context,snapshot) {
                  if(data['name'].toString()!="null"){
                    return Padding(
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
                                        color: Colors.green.withOpacity(0.2),
                                        borderRadius:const BorderRadius.all(
                                            Radius.circular(10))),
                                    child: const Center(
                                        child: Icon(
                                          IconlyBold.info_circle,
                                          color: Colors.green,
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
                                              widget.id.toString(),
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
                    );
                  }else{
                    return Padding(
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
                                          IconlyBold.info_circle,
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
                                          'Your not in a team yet!',
                                          style: const TextStyle(
                                              color: Colors.black,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 22,
                                              fontFamily: 'steve'),
                                        ),

                                      ]
                                  )
                                ]
                            )
                        )
                    );
                  }
                }
              ),
              const SizedBox(height: 20,),
              data['name'].toString()=="null"?Container():Row(
                children:const [
                  SizedBox(width: 24,),
                  Text('Team Members',style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 22
                  ),),                  SizedBox(width: 24,),Icon(
                    IconlyBold.user_3,
                    color: Colors.blue,
                    size: 22,
                  )
                ],
              ),
              Expanded(
                child: FirebaseAnimatedList(
                  query: ref,
                  itemBuilder: (BuildContext context, DataSnapshot snapshot,
                      Animation<double> animation, int index) {
                    final json = snapshot.value;
                    Map<String,dynamic> data = jsonDecode(jsonEncode(json));
                    print("data" );
                    print(data);
                    return InkWell(
                        onTap: (){
                          final user = FirebaseAuth.instance.currentUser;
                          if (user != null && data['userid'] == user.uid) {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("It's You!")));
                          }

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
                                            color: Colors.blue.withOpacity(0.2),
                                            borderRadius:const BorderRadius.all(
                                                Radius.circular(10))),
                                        child: const Center(
                                            child: Icon(
                                              IconlyBold.profile,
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
                                            Text(
                                              data['email'],
                                              style: const TextStyle(
                                                  color: Colors.black,
                                                  fontFamily: 'steve'),
                                            ),
                                            const SizedBox(height: 20,),

                                            Text(
                                              "Added On: "+ data['date'].toString().substring(0,10),
                                              style: const TextStyle(
                                                  color: Colors.grey,
                                                  fontFamily: 'steve'),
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
              ),
            ],
          ),
        ));
  }
  Future<Map<String,dynamic>>getData()async{
    FirebaseDatabase.instance.ref().child('Teams').child(widget.id.toString()).get().then((value) {
      if(value.value!=null){
        setState(() {
          data=jsonDecode(jsonEncode(value.value));
        });
      }
    });
    return data;
  }
}
