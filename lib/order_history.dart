import 'package:flutter/material.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:firebase_database/firebase_database.dart';
import 'custom_widgets.dart';
import 'colors.dart';

final DatabaseReference databaseReferenceOrdersHistory =
    FirebaseDatabase.instance.ref().child('users/03006884579/orders');

class OrdersHistory extends StatefulWidget {
  const OrdersHistory({super.key});

  @override
  orders_historyState createState() => orders_historyState();
}

class orders_historyState extends State<OrdersHistory> {
  @override
  void setState(VoidCallback fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          isDarkMode ? const Color.fromARGB(255, 12, 12, 12) : background_white,
      body: SafeArea(
        child: Container(
          constraints: const BoxConstraints(
            maxHeight: double.infinity,
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 20, top: 10),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: isDarkMode ? white : black,
                          size: 22,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 20, top: 10),
                      child: Text('Orders',
                          style: TextStyle(
                              color: isDarkMode ? white : black,
                              fontSize: 22,
                              fontWeight: FontWeight.w500)),
                    )
                  ],
                ),
                const SizedBox(
                  height: 15,
                ),
                FirebaseAnimatedList(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    scrollDirection: Axis.vertical,
                    query: databaseReferenceOrdersHistory,
                    itemBuilder: (BuildContext context, DataSnapshot snapshot,
                        Animation<double> animation, index) {
                      Map data = snapshot.value as Map;
                      String key = snapshot.key ?? 'Null';
                      String name = data['name'];
                      String phone = data['phone'];
                      int delivery = data['shipping'];
                      int discount = data['discount'];
                      String address = data['address'];
                      String time = data['time'];
                      String status = data['status'];
                      int price = data['price'];
                      Map items = data['items'];

                      print(data);

                      return Padding(
                          padding: const EdgeInsets.only(
                              top: 5, left: 10, right: 10),
                          child: ordersCard(
                              status: status,
                              orderId: key,
                              time: time,
                              name: name,
                              phone: int.parse(phone),
                              address: address,
                              delivery: delivery,
                              discount: discount,
                              total: price,
                              items: items));
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  double _calculateDropdownHeight(BoxConstraints constraints) {
    // Calculate the required height based on the number of options
    const optionHeight = 56.0; // Adjust this value to fit your option's height
    const numOptions = 3; // Replace with the actual number of options
    final dropdownHeight = optionHeight * numOptions;
    final maxHeight = constraints.maxHeight *
        0.8; // Adjust this value to limit the max height

    return dropdownHeight > maxHeight ? maxHeight : dropdownHeight;
  }
}
