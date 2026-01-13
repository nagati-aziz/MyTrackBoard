import 'dart:io';
import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:image_picker/image_picker.dart';

class CreateHolidayRequest extends StatefulWidget {
  const CreateHolidayRequest({Key? key}) : super(key: key);

  @override
  _CreateHolidayRequestState createState() => _CreateHolidayRequestState();
}

class _CreateHolidayRequestState extends State<CreateHolidayRequest> {
  TextEditingController title = TextEditingController();
  TextEditingController description = TextEditingController();
  TextEditingController dueDate = TextEditingController();
  final GlobalKey<FormState> _key = GlobalKey();
  bool loading = false;
  bool loading1 = false;
  File? _imageFile;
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

  @override
  void dispose() {
    dueDate.dispose();
    description.dispose();
    title.dispose();
    // TODO: implement dispose
    super.dispose();
  }

  String getRandomString(int length) => String.fromCharCodes(Iterable.generate(
      length, (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length))));

  ///NOTE: Only supported on Android & iOS
  ///Needs image_picker plugin {https://pub.dev/packages/image_picker}
  final picker = ImagePicker();
  bool picked = false;
  String path = '';

  Future<String> pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
        picked = true;
      });
      return pickedFile.path;
    }
    return '';
  }

  String? userId = FirebaseAuth.instance.currentUser?.uid.toString();
  String url = '';

  Future<String> uploadImagetFirebase(String imagePath) async {
    await FirebaseStorage.instance
        .ref(imagePath)
        .putFile(File(imagePath))
        .then((taskSnapshot) {
      print("task done");

      if (taskSnapshot.state == TaskState.success) {
        FirebaseStorage.instance.ref(imagePath).getDownloadURL().then((value) {
          setState(() {
            url = value;
          });
        }).onError((onError, s) {
          print('steve errorr');
        });
      }
    });

    return url;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(
                height: 22,
              ),
              Row(
                children: const [
                  Padding(
                    padding: EdgeInsets.all(12.0),
                    child: Text(
                      'Create A Holiday Request',
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                    ),
                  ),
                ],
              ),
              Form(
                  key: _key,
                  child: Column(
                    children: [
                      TextFormField(
                        validator: (value) {
                          if (value!.isEmpty || value.toString() == '') {
                            return 'Please Enter Title';
                          } else {
                            return null;
                          }
                        },
                        textInputAction: TextInputAction.done,
                        controller: title,
                        onChanged: (value) {},
                        keyboardType: TextInputType.emailAddress,
                        autofocus: false,
                        decoration: InputDecoration(
                          hintText: 'Cause',
                          contentPadding:
                              const EdgeInsets.fromLTRB(20.0, 15.0, 20.0, 15.0),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0)),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: BorderSide(
                                color: Colors.grey[900]!, width: 1.0),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: const BorderSide(
                                color: Colors.grey, width: 1.0),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 22,
                      ),
                      TextFormField(
                        validator: (value) {
                          if (value!.isEmpty || value.toString() == '') {
                            return 'Please Enter Cause';
                          } else {
                            return null;
                          }
                        },
                        textInputAction: TextInputAction.done,
                        controller: description,
                        onChanged: (value) {},
                        keyboardType: TextInputType.emailAddress,
                        autofocus: false,
                        decoration: InputDecoration(
                          hintText: 'Description',
                          contentPadding:
                              const EdgeInsets.fromLTRB(20.0, 15.0, 20.0, 15.0),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0)),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: BorderSide(
                                color: Colors.grey[900]!, width: 1.0),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: const BorderSide(
                                color: Colors.grey, width: 1.0),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 22,
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(25, 0, 25, 0),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return 'Please enter Date';
                                    } else {
                                      return null;
                                    }
                                  },
                                  readOnly: true,
                                  onTap: () async {
                                    await _selectDate(context);
                                    dueDate.text = "${selectedDate.toLocal()}"
                                        .split(' ')[0];
                                  },
                                  controller: dueDate,
                                  keyboardType: TextInputType.emailAddress,
                                  decoration: const InputDecoration(
                                    filled: true,
                                    prefixIcon: Icon(Icons.date_range),
                                    enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Colors.transparent,
                                            width: 0.0),
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(50))),
                                    border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(50))),
                                    hintText: "Holiday Date",
                                  )),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      InkWell(
                        onTap: () async {
                          pickImage().then((value) {
                            setState(() {
                              path = value;
                              loading1 = true;
                            });
                            print(path);
                          });
                        },
                        child: Container(
                          child: Center(
                            child: Text(
                              !loading1
                                  ? 'Select image'
                                  : 'edit selected image',
                              style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w900,
                                  fontFamily: 'Mulish'),
                            ),
                          ),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              color: Colors.greenAccent),
                          width: MediaQuery.of(context).size.width * 0.8,
                          height: 50,
                        ),
                      ),
                      const SizedBox(
                        height: 42,
                      ),
                      !loading
                          ? InkWell(
                              onTap: () async {
                                if (_key.currentState!.validate()) {
                                  if (!picked) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                            content: Text('select image')));
                                  } else {

                                    if (selectedDate.isBefore(DateTime.now())) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(const SnackBar(
                                              content: Text(
                                                  'Please enter a valid date')));
                                    } else {
                                      setState(() {
                                        loading = true;
                                      });
                                      uploadImagetFirebase(path).then((value) {
                                        Future.delayed(
                                            const Duration(seconds: 3), () {
                                          print(url);
                                          FirebaseDatabase.instance
                                              .ref('HolidaysRequests')
                                              .push()
                                              .set({
                                            'title': title.text,
                                            'description': description.text,
                                            "image": url,
                                            "by": userId,
                                            'date': DateTime.now().toString(),
                                            'email': FirebaseAuth
                                                .instance.currentUser?.email
                                                .toString(),
                                            'status': "Pending",
                                            'due': dueDate.text,
                                          });

                                          setState(() {
                                            loading = false;
                                          });
                                          Navigator.pop(context);
                                        });
                                      }).onError((error, stackTrace) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(const SnackBar(
                                                content: Text(
                                                    'Oups, something went wrong, please try again')));
                                      });
                                    }
                                  }
                                  // uploadImageToFirebase(context);
                                }
                              },
                              child: Container(
                                child: Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: const [
                                      Text(
                                        'Send Request',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w900,
                                            fontFamily: 'Mulish'),
                                      ),
                                      Icon(
                                        IconlyBold.send,
                                        color: Colors.white,
                                      )
                                    ],
                                  ),
                                ),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(25),
                                    color: Colors.indigo),
                                width: MediaQuery.of(context).size.width * 0.8,
                                height: 50,
                              ),
                            )
                          : const CircularProgressIndicator(),
                    ],
                  ))
            ],
          ),
        ),
      ),
    ));
  }
}
