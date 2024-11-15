// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';

class OrdersHistory extends StatefulWidget {
  const OrdersHistory({super.key});

  @override
  orders_historyState createState() => orders_historyState();
}

class orders_historyState extends State<OrdersHistory> {
  bool visible = false;
  List<String> data = [
    'Data 4',
    'Data 5',
    'Data 6',
    'Data 7',
    'Data 8',
    // 'Data 9',
    // 'Data 10',
  ];

  @override
  Widget build(BuildContext context) {
    return Material(
        child: Padding(
      padding: const EdgeInsets.only(top: 100),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                visible = !visible;
              });
            },
            child: Container(
              constraints: BoxConstraints(
                maxHeight: double.infinity,
              ),
              width: MediaQuery.of(context).size.width * 0.85,
              color: Colors.grey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Container Title',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Visibility(
                    visible: visible,
                    child: Container(
                      color: Colors.amber,
                      child: ListView(
                        shrinkWrap: true,
                        children: data.map((item) {
                          return ListTile(
                            title: Text(item),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                visible = !visible;
              });
            },
            child: Container(
              constraints: BoxConstraints(
                maxHeight: double.infinity,
              ),
              width: MediaQuery.of(context).size.width * 0.85,
              color: Colors.grey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Container Title',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Visibility(
                    visible: visible,
                    child: Container(
                      color: Colors.amber,
                      child: ListView(
                        shrinkWrap: true,
                        children: data.map((item) {
                          return ListTile(
                            title: Text(item),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ));
  }
}
