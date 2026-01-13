import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';

class pageRequestDetails extends StatefulWidget {
  pageRequestDetails({Key? key, this.data}) : super(key: key);
  final data;

  @override
  _pageRequestDetailsState createState() => _pageRequestDetailsState();
}

class _pageRequestDetailsState extends State<pageRequestDetails> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.indigo,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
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
                            child: Text(widget.data['title'],
                                style: const TextStyle(
                                    fontWeight: FontWeight.w900))),
                      ],
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(widget.data['description'].toString()),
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
                            widget.data['image'],
                            height: 200,
                            width: 300,
                            fit: BoxFit.cover,
                            loadingBuilder: (BuildContext context, Widget child,
                                ImageChunkEvent? loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Center(
                                child: CircularProgressIndicator(
                                  value: loadingProgress.expectedTotalBytes !=
                                          null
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
                            Text(
                              "BY: " + widget.data['email'].toString(),
                              style: const TextStyle(
                                  fontStyle: FontStyle.italic,
                                  fontWeight: FontWeight.w900),
                            ),
                            Text("  at,  :" +
                                widget.data['date'].toString().substring(0, 10))
                          ],
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const Divider(),
            InkWell(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                child: Container(
                  decoration: const BoxDecoration(
                      color: Color(0xfff6f5f8),
                      borderRadius: BorderRadius.all(Radius.circular(20))),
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
                            borderRadius:
                                const BorderRadius.all(Radius.circular(10))),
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
                            "Admin Response",
                            style: TextStyle(
                                color: Colors.grey, fontFamily: 'steve'),
                          ),
                          Builder(builder: (context) {
                            if (widget.data['status'].toString() == 'Pending') {
                              return Row(
                                children: [
                                  Text(
                                    ' Pending',
                                    style: const TextStyle(
                                        color: Colors.amber,
                                        fontFamily: 'steve',
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Icon(
                                    Icons.pending,
                                    color: Colors.amber,
                                  )
                                ],
                              );
                            } else if (widget.data['status'].toString() ==
                                'Accepted') {
                              return Row(
                                children: [
                                  Text(
                                    ' Accepted',
                                    style: const TextStyle(
                                        color: Colors.green,
                                        fontFamily: 'steve',
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Icon(
                                    Icons.check_circle,
                                    color: Colors.green,
                                  )
                                ],
                              );
                            } else {
                              return Row(
                                children: [
                                  Text(
                                    ' Rejected',
                                    style: const TextStyle(
                                        color: Colors.red,
                                        fontFamily: 'steve',
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Icon(
                                    Icons.cancel,
                                    color: Colors.red,
                                  )
                                ],
                              );
                            }
                          })
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ));
  }
}
