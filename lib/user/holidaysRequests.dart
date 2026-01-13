import 'dart:convert';
import 'package:iconly/iconly.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/user/req_details.dart';

import '../config/routing.dart';
import 'create_holiday_req.dart';
import 'create_reqeusts.dart';

class HolidaysRequestsPage extends StatefulWidget {
  const HolidaysRequestsPage({Key? key}) : super(key: key);

  @override
  _HolidaysRequestsPageState createState() => _HolidaysRequestsPageState();
}

class _HolidaysRequestsPageState extends State<HolidaysRequestsPage> {
  int textLength = 0;


  @override
  void dispose() {
    super.dispose();
  }

  String? id = FirebaseAuth.instance.currentUser?.uid;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
              elevation: 0,
              foregroundColor: Colors.black,
              backgroundColor: Colors.white,
              title: const Text('Holidays Requests'),
              actions: [
                IconButton(
                    onPressed: () {
                      Navigator.of(context)
                          .push(Routing().createRoute(const CreateHolidayRequest()));
                    },
                    icon: const Icon(Icons.add))
              ]),
          body: FirebaseAnimatedList(
            query: FirebaseDatabase.instance.ref().child('HolidaysRequests'),
            itemBuilder: (context, snapshot, animation, index) {
              final json = snapshot.value;
              Map<String, dynamic> data = jsonDecode(jsonEncode(json));
              if (data['by'] == id) {
                return Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12)),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                    child: Text(data['title'],
                                        style: const TextStyle(
                                            fontWeight: FontWeight.w900))),
                                InkWell(
                                  onTap: (){
                                    Navigator.of(context).push(Routing().createRoute(pageRequestDetails(data:data)));
                                  },
                                  child: Container(
                                    height: 40,
                                    width: 100,
                                    decoration: BoxDecoration(
                                        color: Colors.blue.withOpacity(0.2),
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(10))),
                                    child:  const Center(
                                      child:  Text('Details'),),
                                  ),
                                ),

                                SizedBox(width: 12,),
                                Container(
                                  height: 40,
                                  width: 40,
                                  decoration: BoxDecoration(
                                      color: Colors.red.withOpacity(0.2),
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(10))),
                                  child: InkWell(
                                      onTap: () {
                                        FirebaseDatabase.instance.ref().child('HolidaysRequests').child(snapshot.key.toString()).remove();
                                      },
                                      child: const Icon(
                                        Icons.delete,
                                        color: Colors.red,
                                      )),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(data['description'].toString()),
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            Column(
                              children: [
                                SizedBox(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(8.0),
                                      child: Image.network(
                                        data['image'],
                                        height: 200,
                                        width: 300,
                                        fit: BoxFit.cover,
                                        loadingBuilder: (BuildContext context, Widget child,
                                            ImageChunkEvent? loadingProgress) {
                                          if (loadingProgress == null) return child;
                                          return Center(
                                            child: CircularProgressIndicator(
                                              value: loadingProgress.expectedTotalBytes != null
                                                  ? loadingProgress.cumulativeBytesLoaded /
                                                  loadingProgress.expectedTotalBytes ?? 0
                                                  : null,
                                            ),
                                          );
                                        },
                                      ),
                                    )),
                                const SizedBox(
                                  height: 22,
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text("BY: " + data['email'].toString(),style: const TextStyle(fontStyle: FontStyle.italic,fontWeight: FontWeight.w900),),
                                    Text("  at,  :" + data['date'].toString().substring(0, 10))
                                  ],
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Divider()
                  ],
                );
              } else {
                return Container();
              }
            },
          ),
        ));
  }
}
