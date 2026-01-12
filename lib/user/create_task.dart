import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

import '../styles/colors.dart';

class CreateTask extends StatefulWidget {
  const CreateTask({Key? key}) : super(key: key);

  @override
  _CreateTaskState createState() => _CreateTaskState();
}

class _CreateTaskState extends State<CreateTask> {
  TextEditingController name = TextEditingController();
  TextEditingController description = TextEditingController();
  TextEditingController spec = TextEditingController();
  TextEditingController dueDate = TextEditingController();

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
        title: const Text('Create Task'),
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
                      'Create a new Task',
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
                              return 'Please enter Task Name';
                            }
                            return null;
                          },
                          autofocus: false,
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            hintText: 'Task Name',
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
                              return 'Please enter Task Description';
                            }
                            return null;
                          },
                          autofocus: false,
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            hintText: 'Task Description',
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
                Padding(
                  padding: const EdgeInsets.fromLTRB(25, 0, 25, 0),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Please enter Due Date';
                              } else {
                                return null;
                              }
                            },
                            readOnly: true,
                            onTap: () async {
                              await _selectDate(context);
                              dueDate.text =
                                  "${selectedDate.toLocal()}".split(' ')[0];
                            },
                            controller: dueDate,
                            keyboardType: TextInputType.emailAddress,
                            decoration: const InputDecoration(
                              filled: true,
                              prefixIcon: Icon(Icons.date_range),
                              enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Colors.transparent, width: 0.0),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(50))),
                              border: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(50))),
                              hintText: "Due Date",
                            )),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 50,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    !loading
                        ? Container(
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

                                    FirebaseDatabase.instance
                                        .ref('AllTasks')
                                        .push()
                                        .set({
                                      "name": name.text,
                                      "description": description.text,
                                      "dueDate": selectedDate.toString(),
                                      "status": 'pending',
                                      "user": FirebaseAuth
                                          .instance.currentUser!.uid
                                    });

                                    setState(() {
                                      loading = false;
                                    });
                                    Navigator.pop(context);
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
                          )
                        : const CircularProgressIndicator(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    ));
  }

  final _chars =
      'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
  final Random _rnd = Random();
  DateTime selectedDate = DateTime.now();
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(1800, 8),
        lastDate: DateTime(2101));
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  String getRandomString(int length) => String.fromCharCodes(Iterable.generate(
      length, (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length))));

}
