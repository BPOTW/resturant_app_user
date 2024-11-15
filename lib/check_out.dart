// ignore_for_file: prefer_const_constructors
import 'dart:async';
import 'package:intl/intl.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'colors.dart';
import 'custom_widgets.dart';
import 'references.dart';

class Checkout extends StatefulWidget {
  const Checkout({super.key});

  @override
  checkotpage createState() => checkotpage();
}

// final DatabaseReference databaseReferenceCart =
//     FirebaseDatabase.instance.ref().child('users/03006884579/cart');
// final DatabaseReference databaseReferencefixed =
//     FirebaseDatabase.instance.ref().child('fixed');
// final DatabaseReference databaseReferenceCoupons =
//     FirebaseDatabase.instance.ref().child('users/03006884579/coupons');
// final DatabaseReference databaseReferenceOrders =
//     FirebaseDatabase.instance.ref().child('orders');
// final DatabaseReference databaseReferenceUsers =
//     FirebaseDatabase.instance.ref().child('users/03006884579/info');
// final DatabaseReference databaseReferenceOrdersHistory =
//     FirebaseDatabase.instance.ref().child('users/03006884579/orders');

List<int> size_price = [];
List<int> cheeze_price = [];
List<int> chicken_price = [];

List<String> extra_index = ['0', '0', '0'];

int size_count = 0;
int chicken_count = 0;
int cheeze_count = 0;

int dip_count = 0;
int cheeze = 0;
int dip_price = 0;
int chicken = 0;
int size = 0;

class checkotpage extends State<Checkout> {
  bool addtoCart = false;
  bool isInternet = false;
  bool isCouponApplied = false;
  int Price = 0;
  int itemPrice = 0;
  late int totalPrice = 0;
  int delivery = 0;
  int discount = 0;
  Map<String, dynamic> placeOrderDataa = {
    'name': 'zain ali',
    'address': 'nawab colony',
    'phone': '03006884579',
    'totalprice': '4000',
    'time': 'timeStamp',
    'discount': '100',
    'shipping': '0',
    'items': {},
  };
  Map<String, dynamic> placeOrderDataHistory = {
    'status': 'Pending',
    'name': 'zain ali',
    'address': 'nawab colony',
    'phone': '03006884579',
    'price': '4000',
    'time': 'timeStamp',
    'discount': '100',
    'shipping': '0',
    'items': {
      'Cheezy Tikka': {
        'price': 0,
        'size': 'small',
        'count': 0,
      },
    },
  };

  final FocusNode _focusNode = FocusNode();

  final TextEditingController _textEditingController = TextEditingController();
  String _couponCode = '';

  String _errorText = '';
  String address = '';

  @override
  void setState(VoidCallback fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  String getTime() {
    DateTime currentTime = DateTime.now();
    String formattedDateTime =
        DateFormat('yyyy-MM-dd h:mm:ss a').format(currentTime);
    // print(formattedDateTime);
    return formattedDateTime.toString();
  }

  Future? collectData() async {
    await databaseReferenceUserInfo.once().then((event) {
      DataSnapshot snapshot = event.snapshot;
      Map<dynamic, dynamic> value = snapshot.value as Map<dynamic, dynamic>;
      setState(() {
        placeOrderDataa = {
          'name': value['fname'] + ' ' + value['lname'],
          'address': value['address'],
          'phone': value['phone'],
          'totalprice': (Price + delivery) - discount,
          'time': getTime(),
          'discount': discount,
          'shipping': delivery,
          'items': {}
        };
        placeOrderDataHistory = {
          'name': value['fname'] + ' ' + value['lname'],
          'address': value['address'],
          'phone': value['phone'],
          'price': (Price + delivery) - discount,
          'discount': discount,
          'shipping': delivery,
          'time': getTime(),
          'status': 'Pending',
          'items': {}
        };
      });
      // print(placeOrderDataa);
      addtoCart = true;
    }).catchError((error) {
      addtoCart = false;
      // print('Failed to update data: $error');
    });
    await databaseReferenceCart.once().then((event) {
      DataSnapshot snapshot = event.snapshot;
      Map<dynamic, dynamic> items = snapshot.value as Map<dynamic, dynamic>;
      print(items);
      setState(() {
        placeOrderDataa['items'] = items;
        items.forEach((key, value) {
          placeOrderDataHistory['items'][value['name']] = {
            'price': value['totalprice'],
            'count': value['count'],
            'size': value['size'],
          };
        });
      });
      print(placeOrderDataHistory);
      addtoCart = true;
    }).catchError((error) {
      addtoCart = false;
      // print('Failed to update data: $error');
    });
  }

  Future placeOrder() async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Center(
            child: CircularProgressIndicator(
          color: red,
        ));
      },
    );
    await collectData();
    if (addtoCart) {
      await databaseReferenceOrders
          .push()
          .update(placeOrderDataa)
          .then((value) {
        // print('Data updated successfully');
        addedSuccessfuly();
      }).catchError((error) {
        // print('Failed to update data: $error');
        error();
      });
      await databaseReferenceOrdersHistory
          .push()
          .update(placeOrderDataHistory)
          .then((value) {
        // print('Data updated successfully');
        addedSuccessfuly();
      }).catchError((error) {
        // print('Failed to update data: $error');
        error();
      });
    } else {
      placeOrderDataa.clear();
      // print(placeOrderDataa);
      return error();
    }
  }

  Future addedSuccessfuly() {
    Navigator.pop(context);
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: Dialog(
              backgroundColor: const Color.fromARGB(0, 0, 0, 0),
              child: Container(
                decoration: BoxDecoration(
                  color: white,
                  borderRadius: BorderRadius.circular(15),
                ),
                height: 70,
                child: Center(
                  child: Text('Order placed',
                      style: TextStyle(
                          color: black,
                          fontWeight: FontWeight.w500,
                          fontSize: 15)),
                ),
              )),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    // print(Price);
    if (Price == 0) {
      setState(() {
        delivery = 0;
      });
    }
    databaseReferenceCart.onValue.listen((event) {
      DataSnapshot snapshot = event.snapshot;
      Map<dynamic, dynamic> items =
          snapshot.value != null ? snapshot.value as Map<dynamic, dynamic> : {};
      int newTotalPrice = 0;
      items.forEach((key, value) {
        int price = value['itemprice'] as int;
        int quantity = value['count'] as int;
        newTotalPrice += price * quantity;
        // int price = value["tag"] == 'pizza'
        //     ? int.parse(value["totalprice"])
        //     : int.parse(value["itemprice"]);
        // int quantity = value["count"];
        // newTotalPrice += price * quantity;
      });
      setState(() {
        Price = newTotalPrice;
        if (Price == 0) {
          delivery = 0;
        }
      });

      // print('Total price ${newTotalPrice}');
    });
    databaseReferenceUserInfo.onValue.listen((event) {
      DataSnapshot snapshot = event.snapshot;
      Map<dynamic, dynamic> data =
          snapshot.value != null ? snapshot.value as Map<dynamic, dynamic> : {};
      setState(() {
        address = data['address'];
      });

      // print('Total price ${newTotalPrice}');
    });

    databaseReferencefixed.child('delivery').onValue.listen((event) {
      int data = event.snapshot.value as int;
      // print(data);
      setState(() {
        if (Price > 1) {
          delivery = data;
        }
      });
    });
  }

  void updateAddItem(String key, int count) {
    // print('ID ${key} count ${count}');
    databaseReferenceCart.child(key).update({'count': count + 1}).then((value) {
      // print('Data updated successfully');
    }).catchError((error) {
      // print('Failed to update data: $error');
    });
  }

  void updateReduceItem(String key, int count) {
    // print('ID ${key} count ${count}');
    databaseReferenceCart.child(key).update({'count': count - 1}).then((value) {
      // print('Data updated successfully');
    }).catchError((error) {
      // print('Failed to update data: $error');
    });
  }

  void removeItem(String key) {
    databaseReferenceCart.child(key).remove().then((value) {
      // print('Data removed successfully');
      // removedSuccessfuly();
    }).catchError((error) {
      // print('Failed to remove data: $error');
      error();
    });
    // setState(() {
    //   Price = 0;
    // });
  }

  Future removedSuccessfuly() {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: Dialog(
              backgroundColor: const Color.fromARGB(0, 0, 0, 0),
              child: Container(
                decoration: BoxDecoration(
                  color: fill,
                  borderRadius: BorderRadius.circular(15),
                ),
                height: 70,
                child: Center(
                  child: Text('Item removed successfully',
                      style: TextStyle(
                          color: white,
                          fontWeight: FontWeight.w500,
                          fontSize: 15)),
                ),
              )),
        );
      },
    );
  }

  Future error() {
    Navigator.pop(context);
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: Dialog(
              backgroundColor: const Color.fromARGB(0, 0, 0, 0),
              child: Container(
                decoration: BoxDecoration(
                  color: fill,
                  borderRadius: BorderRadius.circular(15),
                ),
                height: 70,
                child: Center(
                  child: Text('Something went wrong',
                      style: TextStyle(
                          color: white,
                          fontWeight: FontWeight.w500,
                          fontSize: 15)),
                ),
              )),
        );
      },
    );
  }

  Future error2() {
    Navigator.pop(context);
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: Dialog(
              backgroundColor: const Color.fromARGB(0, 0, 0, 0),
              child: Container(
                decoration: BoxDecoration(
                  color: fill,
                  borderRadius: BorderRadius.circular(15),
                ),
                height: 70,
                child: Center(
                  child: Text('Please add something to cart',
                      style: TextStyle(
                          color: white,
                          fontWeight: FontWeight.w500,
                          fontSize: 15)),
                ),
              )),
        );
      },
    );
  }

  Future? addDiscount(String code) async {
    if (code.isNotEmpty) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return Center(
              child: CircularProgressIndicator(
            color: red,
          ));
        },
      );
      //get sprite id
      await databaseReferenceCoupons.child(code).once().then((event) {
        if (event.snapshot.value != null) {
          // Handle the retrieved value
          // print('Retrieved value: ${event.snapshot.value}');
          setState(() {
            discount = event.snapshot.value as int;
            _errorText = '';
            isCouponApplied = true;
          });
        } else {
          // Value not found
          // print('Value not found');
          setState(() {
            discount = 0;
            _errorText = 'No coupon found';
          });
        }
      }).catchError((error) {
        // print('Failed to retrieve value: $error');
      });
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _textEditingController.dispose();
    super.dispose();
  }

  void _removeFocus() {
    _focusNode.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    double deviceWidth = MediaQuery.of(context).size.width;
    // double deviceHeight = MediaQuery.of(context).size.height;

    return MaterialApp(
      color: black,
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor:
            isDarkMode ? Color.fromARGB(255, 12, 12, 12) : background_white,
        body: SafeArea(
          child: GestureDetector(
            onTap: _removeFocus,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 10, left: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        IconButton(
                          icon: Icon(Icons.arrow_back,
                              color: isDarkMode ? white : black),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        Text(
                          'Checkout',
                          style: TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.w600,
                              color: isDarkMode ? white : black),
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 15, left: 35),
                    child: Text(
                      'Deliver to',
                      style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w500,
                          color: isDarkMode ? white : Colors.amber),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 33, top: 10),
                    child: GestureDetector(
                      onTap: () {
                        // showDialog(
                        //   context: context,
                        //   builder: (BuildContext context) {
                        //     return CustomDialogBox(); // Custom dialog box widget
                        //   },
                        // );
                      },
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomButton(
                            borderColor: red,
                            fillColor: red,
                            width: 40,
                            height: 40,
                            icon: Icons.location_on,
                            iconColor: white,
                            size: 22,
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Address',
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: isDarkMode
                                          ? white
                                          : secondaryTextColor),
                                ),
                                SizedBox(
                                  height: 0,
                                ),
                                Container(
                                    constraints: BoxConstraints(
                                        maxWidth:
                                            MediaQuery.of(context).size.width *
                                                0.75),
                                    child: Text(
                                      address,
                                      style: TextStyle(
                                          fontSize: 14,
                                          color: secondaryTextColor),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 2,
                                    )),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    width: deviceWidth,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: 20),
                        //-------------
                        FirebaseAnimatedList(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          scrollDirection: Axis.vertical,
                          query: databaseReferenceCart,
                          itemBuilder: (BuildContext context,
                              DataSnapshot snapshot,
                              Animation<double> animation,
                              index) {
                            Map data = snapshot.value as Map;
                            // print(data);
                            String key = snapshot.key ?? 'Null';
                            String name = data['name'];
                            String img = data['img'];
                            String tag = data['tag'];
                            if (tag == 'pizza') {
                              itemPrice = data['totalprice'];
                            } else {
                              itemPrice = data['itemprice'];
                            }

                            int count = data['count'];

                            // calculatePrice(price, count);
                            return Padding(
                              padding: const EdgeInsets.only(top: 0),
                              child: Column(
                                children: [
                                  Container(
                                    height: 110,
                                    width: deviceWidth * 1,
                                    decoration: BoxDecoration(
                                      color:
                                          isDarkMode ? fill : background_white,
                                      borderRadius: BorderRadius.circular(0),
                                    ),
                                    child: Row(
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(left: 20),
                                          child: SizedBox(
                                              height: 70,
                                              width: 70,
                                              child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(20),
                                                  child: Image.network(
                                                    'https://firebasestorage.googleapis.com/v0/b/fir-b18fc.appspot.com/o/$img.png?alt=media',
                                                    loadingBuilder: (BuildContext
                                                            context,
                                                        Widget child,
                                                        ImageChunkEvent?
                                                            loadingProgress) {
                                                      if (loadingProgress ==
                                                          null) return child;
                                                      return Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(20.0),
                                                        child: Stack(
                                                            alignment: Alignment
                                                                .center,
                                                            children: [
                                                              // SizedBox(
                                                              //   width: MediaQuery.of(context).size.width * 0.78,
                                                              //   height:
                                                              //       MediaQuery.of(context).size.height * 0.175,
                                                              // ),
                                                              SizedBox(
                                                                width: 50,
                                                                height: 50,
                                                                child:
                                                                    CircularProgressIndicator(
                                                                  color: red,
                                                                  value: loadingProgress
                                                                              .expectedTotalBytes !=
                                                                          null
                                                                      ? loadingProgress
                                                                              .cumulativeBytesLoaded /
                                                                          loadingProgress
                                                                              .expectedTotalBytes!
                                                                      : null,
                                                                ),
                                                              ),
                                                            ]),
                                                      );
                                                    },
                                                    errorBuilder: (context,
                                                        error, stackTrace) {
                                                      return Image.asset(
                                                          'assets/imgs/logo.png',
                                                          width: 70,
                                                          height: 70,
                                                          fit: BoxFit.contain);
                                                    },
                                                  ))),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.only(left: 10),
                                          child: SizedBox(
                                            width: deviceWidth * 0.5,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding:
                                                      EdgeInsets.only(top: 15),
                                                  child: Text(
                                                    name,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: TextStyle(
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        color: isDarkMode
                                                            ? white
                                                            : black),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsets.only(
                                                      top: 2, left: 5),
                                                  child: Text(
                                                    'PKR.$itemPrice',
                                                    style: TextStyle(
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        color:
                                                            secondaryTextColor),
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          top: 7, left: 0),
                                                  child: Row(
                                                    children: [
                                                      InkWell(
                                                        onTap: () {
                                                          if (count > 1) {
                                                            updateReduceItem(
                                                                key, count);
                                                          }
                                                        },
                                                        child: Icon(
                                                            Icons.remove,
                                                            size: 18,
                                                            color: red),
                                                      ),
                                                      SizedBox(
                                                        width: 5,
                                                      ),
                                                      Text(
                                                        '$count',
                                                        style: TextStyle(
                                                            fontSize: 14,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            color: isDarkMode
                                                                ? white
                                                                : secondaryTextColor),
                                                      ),
                                                      SizedBox(
                                                        width: 5,
                                                      ),
                                                      InkWell(
                                                        onTap: () {
                                                          if (count < 20) {
                                                            updateAddItem(
                                                                key, count);
                                                          }
                                                        },
                                                        child: Icon(Icons.add,
                                                            size: 18,
                                                            color:
                                                                Colors.amber),
                                                      )
                                                    ],
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                            child: SizedBox(
                                          width: 1,
                                        )),
                                        Padding(
                                          padding: EdgeInsets.only(right: 10),
                                          child: Padding(
                                            padding: EdgeInsets.only(top: 20),
                                            child: Column(
                                              children: [
                                                Padding(
                                                  padding:
                                                      EdgeInsets.only(top: 0),
                                                  child: InkWell(
                                                    onTap: () {
                                                      removeItem(key);
                                                    },
                                                    child: Icon(
                                                      Icons.close,
                                                      size: 25,
                                                      color: red,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  DashedLine(),
                                ],
                              ),
                            );
                          },
                        ),
                        //-------------
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(left: 30),
                              child: Icon(Icons.account_balance_wallet,
                                  color: red),
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: 20),
                              child: Column(
                                children: [
                                  Text(
                                    'Payment Method',
                                    style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                        color: isDarkMode ? white : black),
                                  ),
                                  SizedBox(
                                    height: 8,
                                  ),
                                  Text('COD-Cash on Delivery',
                                      style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w400,
                                          color: secondaryTextColor)),
                                ],
                              ),
                            )
                          ],
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 20, top: 30),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(left: 10),
                                child: Text('Subtotal',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: isDarkMode ? white : black)),
                              ),
                              Padding(
                                padding: EdgeInsets.only(right: 30),
                                child: Text('Rs.${Price}',
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                        color: secondaryTextColor)),
                              )
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 20, top: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(left: 10),
                                child: Text('Delivery fee',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: isDarkMode ? white : black)),
                              ),
                              Padding(
                                padding: EdgeInsets.only(right: 30),
                                child: Text('Rs.${delivery}',
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                        color: secondaryTextColor)),
                              )
                            ],
                          ),
                        ),
                        Padding(
                          padding:
                              EdgeInsets.only(top: 20, left: 20, right: 20),
                          child: FocusScope(
                            onFocusChange: (hasFocus) {
                              if (!hasFocus) {
                                _removeFocus();
                              }
                            },
                            child: TextField(
                                onChanged: (value) {
                                  if (value.isEmpty || isCouponApplied) {
                                    setState(() {
                                      isCouponApplied = false;
                                      discount = 0;
                                    });
                                  }
                                },
                                controller: _textEditingController,
                                focusNode: _focusNode,
                                cursorColor: secondaryTextColor,
                                spellCheckConfiguration:
                                    SpellCheckConfiguration.disabled(),
                                style: TextStyle(
                                    color: black, fontWeight: FontWeight.w400),
                                decoration: InputDecoration(
                                    errorText:
                                        _errorText.isEmpty ? null : _errorText,
                                    suffix: GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            _couponCode =
                                                _textEditingController.text;
                                            _removeFocus();
                                          });

                                          addDiscount(_couponCode);
                                        },
                                        child: Text(
                                          'Apply',
                                          style: TextStyle(
                                              color: Colors.amber,
                                              fontSize: 15,
                                              fontWeight: FontWeight.w500),
                                        )),
                                    suffixStyle: TextStyle(
                                        color: red,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400),
                                    hintText: 'Enter discount code',
                                    hintStyle:
                                        TextStyle(color: secondaryTextColor),
                                    filled: true,
                                    fillColor: white,
                                    border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                      Radius.circular(4.0),
                                    )),
                                    enabled: true,
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: border,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(4.0),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(color: border),
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(4))))),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 20, top: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(left: 10),
                                child: Text('Discount',
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                        color: isDarkMode ? white : black)),
                              ),
                              Padding(
                                padding: EdgeInsets.only(right: 30),
                                child: Text('Rs.${discount}',
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                        color: secondaryTextColor)),
                              )
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 20, top: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(left: 10),
                                child: Text(
                                  'Total',
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: isDarkMode ? white : black),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(right: 30),
                                child: Text(
                                  'Rs.${(Price + delivery) - discount}',
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: secondaryTextColor),
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                  Center(
                    child: GestureDetector(
                      onTap: () {
                        // print(Price);
                        if (Price > 0) {
                          placeOrder();
                        } else {
                          error2();
                        }
                      },
                      child: Container(
                        width: deviceWidth - 60,
                        height: 60,
                        decoration: BoxDecoration(
                            color: Colors.amber,
                            borderRadius: BorderRadius.circular(20)),
                        child: Center(
                          child: Text(
                            'Place order',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 100,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
