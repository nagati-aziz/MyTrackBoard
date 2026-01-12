import 'dart:math';

import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import '../styles/colors.dart';

class CreateTeam extends StatefulWidget {
  const CreateTeam({Key? key}) : super(key: key);

  @override
  _CreateTeamState createState() => _CreateTeamState();
}

class _CreateTeamState extends State<CreateTeam> {
  TextEditingController name = TextEditingController();
  TextEditingController description = TextEditingController();
  TextEditingController spec = TextEditingController();
  bool loading = false;

  @override
  void dispose() {
    name.dispose();
    description.dispose();
    spec.dispose();
    super.dispose();
  }


  final GlobalKey<FormState> _key = GlobalKey();


  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        foregroundColor: MyColors().primary,
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Create Team'),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(30, 30, 30, 0),
        child: SingleChildScrollView(
          child: Form(
            key: _key,
            child: Column(
              children: [
                Row(
                  children: const [
                    Text(
                      'Create a new team',
                      textAlign: TextAlign.start,
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 50,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width - 80,
                      child: TextFormField(
                          controller: name,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter Team Name';
                            }
                            return null;
                          },
                          autofocus: false,
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            hintText: 'Team Name',
                            contentPadding: const EdgeInsets.fromLTRB(
                                20.0, 10.0, 20.0, 10.0),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide: const BorderSide(
                                  color: Colors.grey, width: 1.0),
                            ),
                          ),
                          onSaved: (String? value) {}),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width - 80,
                      child: TextFormField(
                          controller: description,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter Team Description';
                            }
                            return null;
                          },
                          autofocus: false,
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            hintText: 'Team Description',
                            contentPadding: const EdgeInsets.fromLTRB(
                                20.0, 10.0, 20.0, 10.0),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide: const BorderSide(
                                  color: Colors.grey, width: 1.0),
                            ),
                          ),
                          onSaved: (String? value) {}),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width - 80,
                      child: TextFormField(
                          controller: spec,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter Team Specialization';
                            }
                            return null;
                          },
                          autofocus: false,
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            hintText: 'Team Specialization',
                            contentPadding: const EdgeInsets.fromLTRB(
                                20.0, 10.0, 20.0, 10.0),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide: const BorderSide(
                                  color: Colors.grey, width: 1.0),
                            ),
                          ),
                          onSaved: (String? value) {}),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 50,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    !loading?Container(
                      margin: const EdgeInsets.symmetric(
                          vertical: 16.0, horizontal: 30),
                      child: ButtonTheme(
                        height: 50,
                        child: TextButton(
                          onPressed: () async {
                            if (_key.currentState!.validate()) {
                              setState(() {
                                loading = true;
                              });
                              FirebaseDatabase.instance.ref('Teams').child(getRandomString(6)).set({
                                "name":name.text,
                                "description":description.text,
                                "spec":spec.text,
                                "date":DateTime.now().toString(),
                              }).then((value) {
                                          setState(() {
                                            loading=false;

                                          });
                                          Navigator.pop(context);
                              });
                            }
                          },
                          child: Text('Create',
                              style:
                              Theme.of(context).textTheme.titleSmall),
                        ),
                      ),
                      decoration: BoxDecoration(
                        color: MyColors().primary,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      width: MediaQuery.of(context).size.width - 120,
                    ):const CircularProgressIndicator(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    ));
  }
  final _chars = 'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
  final Random _rnd = Random();

  String getRandomString(int length) => String.fromCharCodes(Iterable.generate(
      length, (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length))));
}
