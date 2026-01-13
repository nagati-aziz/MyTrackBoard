import 'dart:convert';

import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:flutter/material.dart';

class UsersHolidaysRequests extends StatefulWidget {
  const UsersHolidaysRequests({Key? key}) : super(key: key);

  @override
  _UsersHolidaysRequestsState createState() => _UsersHolidaysRequestsState();
}

class _UsersHolidaysRequestsState extends State<UsersHolidaysRequests> {
  int textLength = 0;

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            elevation: 0,
            foregroundColor: Colors.black,
            backgroundColor: Colors.white,
            title: const Text('Users Holidays Requests'),),
          body: FirebaseAnimatedList(
            query: FirebaseDatabase.instance.ref().child('HolidaysRequests'),
            itemBuilder: (context, snapshot, animation, index) {
              final json = snapshot.value;
              Map<String, dynamic> data = jsonDecode(jsonEncode(json));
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
                              Builder(
                                  builder: (context) {
                                    if(data['status']=='Accepted'){
                                      return InkWell(

                                          child: Container(
                                              padding:const EdgeInsets.only(left: 20,right: 20),
                                              height: 40,
                                              decoration: BoxDecoration(
                                                  color: Colors.green.withOpacity(0.2),
                                                  borderRadius: const BorderRadius.all(
                                                      Radius.circular(10))),
                                              child:  Center(
                                                  child: Row(
                                                    children: const[
                                                      Text('Accepted'),
                                                      Icon(
                                                        Icons.check_circle,
                                                        color: Colors.green,
                                                      ),
                                                    ],
                                                  ))));
                                    }else if(data['status']=='Pending'){
                                      return Row(
                                        children: [
                                          InkWell(
                                              onTap: () {
                                                FirebaseDatabase.instance.ref().child('HolidaysRequests').child(snapshot.key.toString()).child('status').set('Accepted');
                                              },
                                              child: Container(
                                                  padding:const EdgeInsets.only(left: 20,right: 20),
                                                  height: 40,
                                                  decoration: BoxDecoration(
                                                      color: Colors.green.withOpacity(0.2),
                                                      borderRadius: const BorderRadius.all(
                                                          Radius.circular(10))),
                                                  child:  Center(
                                                      child: Row(
                                                        children: const[
                                                          Text('Accept'),
                                                          Icon(
                                                            Icons.check_circle,
                                                            color: Colors.green,
                                                          ),
                                                        ],
                                                      )))),
                                          const SizedBox(width: 12,),
                                          InkWell(
                                              onTap: () {
                                                FirebaseDatabase.instance.ref('HolidaysRequests').child(snapshot.key.toString()).child('status').set('Rejected');
                                              },
                                              child: Container(
                                                  padding:const EdgeInsets.only(left: 20,right: 20),
                                                  height: 40,
                                                  decoration: BoxDecoration(
                                                      color: Colors.red.withOpacity(0.2),
                                                      borderRadius: const BorderRadius.all(
                                                          Radius.circular(10))),
                                                  child:  Center(
                                                      child: Row(
                                                        children: const[
                                                          Text('Reject'),
                                                          Icon(
                                                            Icons.cancel,
                                                            color: Colors.red,
                                                          ),
                                                        ],
                                                      )))),
                                        ],
                                      );
                                    }else{
                                      return InkWell(
                                          onTap: () {
                                          },
                                          child: Container(
                                              padding:const EdgeInsets.only(left: 20,right: 20),
                                              height: 40,
                                              decoration: BoxDecoration(
                                                  color: Colors.red.withOpacity(0.2),
                                                  borderRadius: const BorderRadius.all(
                                                      Radius.circular(10))),
                                              child:  Center(
                                                  child: Row(
                                                    children: const[
                                                      Text('Rejected'),
                                                      Icon(
                                                        Icons.cancel,
                                                        color: Colors.red,
                                                      ),
                                                    ],
                                                  ))));

                                    }
                                  }
                              ),
                              const SizedBox(
                                width: 12,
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
                          ),Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              children: [
                                Icon(Icons.calendar_month,color: Colors.grey,),
                                Text('Requested Date:  ',style: TextStyle(
                                  color: Colors.grey
                                ),),
                                Text(data['due'].toString().substring(0,10),style: TextStyle(
                                    color: Colors.black,fontWeight: FontWeight.bold
                                )),
                              ],
                            ),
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
                                      loadingBuilder: (BuildContext context,
                                          Widget child,
                                          ImageChunkEvent? loadingProgress) {
                                        if (loadingProgress == null) return child;
                                        return Center(
                                          child: CircularProgressIndicator(
                                            value: loadingProgress.expectedTotalBytes !=
                                                null
                                                ? loadingProgress
                                                .cumulativeBytesLoaded /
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
                                  Text(
                                    "BY: " + data['email'].toString(),
                                    style: const TextStyle(
                                        fontStyle: FontStyle.italic,
                                        fontWeight: FontWeight.w900),
                                  ),
                                  Text("  at,  :" +
                                      data['date'].toString().substring(0, 10))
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
            },
          ),
        ));
  }
}
