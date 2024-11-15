// ignore_for_file: prefer_const_constructors
// import 'dart:math';
import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_database/ui/firebase_animated_list.dart';
// import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'notifications.dart';
import 'custom_widgets.dart';
import 'firebase_options.dart';
// import 'itemPage.dart';
import 'colors.dart';
// import 'favourites.dart';
import 'flashscreen.dart';
import 'references.dart';

void addToFavourite(String ID) {
  databaseReferenceFavourites.update({ID: ''}).then((_) {}).catchError((error) {
        print('Failed to add item: $error');
      });
}

void removeFromFavourite(String ID) {
  // print(ID);
  databaseReferenceFavourites.child(ID).remove().then((_) {
    // print('Value deleted successfully');
  }).catchError((error) {
    print('Failed to delete value: $error');
  });
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: transparent, // set your desired color here
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: flashScreen(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  MyHomePageState createState() => MyHomePageState();
}

class MyHomePageState extends State<MyHomePage> {
  @override
  void setState(VoidCallback fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  String fname = '';
  String lname = '';
  String address = '';
  String phone = '';
  Map favouriteItems = {};

  String currentTag = 'Pizza';

  String ItemsdisplayName = "Pizza";

  int favourites = 0;
  int orders = 0;
  int cart = 0;
  int selectedCatagory = 1;
  int notification = 0;

  bool moved = true;

  double _initialX = 0.0;

  final double _swipeThreshold = 100.0;

  void _onHorizontalDragStart(DragStartDetails details) {
    _initialX = details.globalPosition.dx;
  }

  void _onHorizontalDragEnd(DragEndDetails details) {
    // Reset initial positions
    setState(() {
      moved = true;
    });
    _initialX = 0.0;
  }

  void _onHorizontalDrag(DragUpdateDetails details) {
    double deltaX = details.globalPosition.dx - _initialX;
    if (deltaX.abs() > _swipeThreshold && moved) {
      if (details.delta.dx > 0) {
        // Right swipe
        setState(() {
          if (selectedCatagory == 4) {
            _changeContainerColor(3);
          } else if (selectedCatagory == 3) {
            _changeContainerColor(2);
          } else if (selectedCatagory == 2) {
            _changeContainerColor(1);
          }
        });
      } else if (details.delta.dx < 0) {
        // Left swipe
        setState(() {
          if (selectedCatagory == 1) {
            _changeContainerColor(2);
          } else if (selectedCatagory == 2) {
            _changeContainerColor(3);
          } else if (selectedCatagory == 3) {
            _changeContainerColor(4);
          }
        });
      }
      setState(() {
        moved = false;
      });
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
                  color: fill,
                  borderRadius: BorderRadius.circular(15),
                ),
                height: 70,
                child: const Center(
                  child: Text('Added to favourites',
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

  void _changeContainerColor(int containerIndex) {
    // print(containerIndex);
    setState(() {
      selectedCatagory = containerIndex;

      pizzaColor = containerIndex == 1 ? red : fill;
      friesColor = containerIndex == 2 ? red : fill;
      burgerColor = containerIndex == 3 ? red : fill;
      iceCreamColor = containerIndex == 4 ? red : fill;

      currentTag = ItemsdisplayName = containerIndex == 1
          ? "Pizza"
          : containerIndex == 2
              ? "Fries"
              : containerIndex == 3
                  ? "Burger"
                  : containerIndex == 4
                      ? "Ice-cream"
                      : "";
    });
  }

  @override
  void initState() {
    super.initState();
    listenToDatabase(setState);
    //get cheeze price
    databaseReferenceFavourites.onValue.listen((event) {
      var data = event.snapshot.value ?? {};
      // print(data);
      setState(() {
        favouriteItems = data as Map<dynamic, dynamic>;
        favourites = favouriteItems.length - 1;
        // print(favouriteItems.length);
      });

      // print(favouriteItems);
    });
    // get orders count
    databaseReferenceUser.child('orders').onValue.listen((event) {
      Map data = event.snapshot.value as Map;
      // print('The received data length is ${data.length} and the data is $data');
      setState(() {
        orders = data.length;
      });
      // print(orders);
    });
    //get cart count
    databaseReferenceUser.child('cart').onValue.listen((event) {
      Map data = event.snapshot.value as Map;
      // print(data);
      setState(() {
        cart = data.length;
      });
      // print(cart);
    });
    //get user info
    databaseReferenceUser.child('info').onValue.listen((event) {
      Map data = event.snapshot.value as Map;
      // print(data);
      setState(() {
        fname = data['fname'];
        lname = data['lname'];
        address = data['address'];
        phone = data['phone'];
      });
    });
    databaseReferenceUser.child('notifications').onValue.listen((event) {
      Map data = event.snapshot.value as Map;
      // print(data);
      setState(() {
        notification = data.length;
        print(notification);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    // double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    // double deviceSize = sqrt((width * width) + (height * height));
    return Scaffold(
      backgroundColor: background_white,
      body: SafeArea(
          child: Stack(children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 60),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 1, top: 5),
                child: Container(
                  decoration: BoxDecoration(
                      border: Border(
                          bottom: BorderSide(
                    color: isDarkMode
                        ? black
                        : const Color.fromARGB(
                            255, 234, 229, 229), //Color(0xFFE2111F)
                    width: 1,
                  ))),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: width * 0.8,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: Column(
                            // mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Deliver To',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Readex Pro',
                                      color: isDarkMode
                                          ? Colors.amber
                                          : black, //Color(0xFFE2111F)
                                      fontSize: 16,
                                    ),
                              ),
                              SizedBox(
                                // width: 165,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Expanded(
                                      // constraints:
                                      //     BoxConstraints.loose(Size(130, 30)),
                                      child: Text(
                                        address,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium!
                                            .copyWith(
                                              fontFamily: 'Readex Pro',
                                              color: isDarkMode
                                                  ? Theme.of(context)
                                                      .secondaryHeaderColor
                                                  : black,
                                              fontSize: 15,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 20),
                        child: Row(
                          children: [
                            //favourite icon
                            Padding(
                              padding: const EdgeInsets.only(right: 0),
                              child: GestureDetector(
                                  onTapUp: (details) {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                notifications()));
                                  },
                                  child: Badge(
                                    isLabelVisible: notification != 0,
                                    label: Text(
                                      '$notification',
                                      style: TextStyle(
                                          color: white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    child: CustomButton(
                                      icon: Icons.notifications_outlined,
                                      iconColor: isDarkMode
                                          ? white
                                          : Color.fromARGB(255, 79, 98, 106),
                                      width: 40,
                                      size: 26,
                                      height: 0,
                                      borderColor: transparent,
                                      fillColor: favouriteIconbutton,
                                    ),
                                  )),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 5, bottom: 0, left: 5, right: 5),
                        child: Container(
                          //Promo container
                          height: 150,
                          width: MediaQuery.of(context).size.width - 40,
                          decoration: BoxDecoration(
                            color: isDarkMode
                                ? background_black
                                : background_white,
                          ),

                          child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: const ImageSlider()),
                        ),
                      ),
                      //
                      Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Padding(
                            padding:
                                EdgeInsetsDirectional.fromSTEB(20, 15, 0, 0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Text(
                                  'Delivering Deliciousness',
                                  style: TextStyle(
                                    color: isDarkMode ? white : Colors.amber,
                                    fontFamily: 'Readex Pro',
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding:
                                EdgeInsetsDirectional.fromSTEB(20, 0, 0, 0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Text(
                                  'to',
                                  style: TextStyle(
                                    color: isDarkMode ? white : Colors.amber,
                                    fontFamily: 'Readex Pro',
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      5, 0, 0, 0),
                                  child: Text(
                                    'Your Doorsteps',
                                    style: TextStyle(
                                      fontFamily: 'Readex Pro',
                                      color: red,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      //
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 20, bottom: 10, left: 20, right: 20),
                        child: Container(
                            alignment: Alignment.center,
                            // height: 195,
                            width: MediaQuery.of(context).size.width * 0.90,
                            color: Color.fromARGB(0, 3, 3, 3),
                            child: Wrap(
                              direction: Axis.horizontal,
                              spacing: 15,
                              runSpacing: 15,
                              children: const [
                                CustomCatagoryButonv2(
                                    PaddingToptitle: 5,
                                    titleColor:
                                        Color.fromARGB(255, 79, 98, 106),
                                    size: 50,
                                    fillColor: red,
                                    tag: 'pizza',
                                    img: 'assets/images/pizza.png',
                                    title: 'Pizza'),
                                CustomCatagoryButonv2(
                                    PaddingToptitle: 5,
                                    titleColor:
                                        Color.fromARGB(255, 79, 98, 106),
                                    size: 50,
                                    fillColor: red,
                                    tag: 'burger',
                                    img: 'assets/images/burger1.png',
                                    title: 'Burger'),
                                CustomCatagoryButonv2(
                                    PaddingToptitle: 5,
                                    titleColor:
                                        Color.fromARGB(255, 79, 98, 106),
                                    size: 50,
                                    tag: 'fries',
                                    fillColor: red,
                                    img: 'assets/images/fries.png',
                                    title: 'Fries'),
                                CustomCatagoryButonv2(
                                    PaddingToptitle: 5,
                                    titleColor:
                                        Color.fromARGB(255, 79, 98, 106),
                                    size: 50,
                                    fillColor: red,
                                    tag: 'icecream',
                                    img: 'assets/images/icecream.png',
                                    title: 'Ice cream'),
                                CustomCatagoryButonv2(
                                    PaddingToptitle: 5,
                                    titleColor:
                                        Color.fromARGB(255, 79, 98, 106),
                                    size: 50,
                                    tag: 'drinks',
                                    fillColor: red,
                                    img: 'assets/images/sprite.png',
                                    title: 'Drinks'),
                              ],
                            )),
                      ),
                      //
                      Container(
                        color: Colors.amber[50],
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  30, 10, 10, 10),
                              child: Row(
                                children: [
                                  Container(
                                    height: 25,
                                    width: 8,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(3),
                                      color: Colors.amber,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 7,
                                  ),
                                  Text(
                                    'App Specials',
                                    style: TextStyle(
                                      color: isDarkMode ? white : black,
                                      fontFamily: 'Readex Pro',
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      //
                      SingleChildScrollView(
                        child: StreamBuilder(
                          stream: databaseReferenceItems.onValue,
                          builder: (context, AsyncSnapshot snapshot) {
                            if (snapshot.hasData) {
                              // Convert firebase data to list
                              Map<dynamic, dynamic> map =
                                  snapshot.data!.snapshot.value as dynamic;
                              List<dynamic> list = [];
                              list.clear();
                              // list = map.values.toList();

                              List<String> keys = [];

                              // Create both lists simultaneously
                              map.forEach((key, value) {
                                list.add(value);
                                keys.add(key.toString());
                              });

                              // Filter both lists together using indices
                              List<int> filteredIndices = [];
                              for (int i = 0; i < list.length; i++) {
                                // Your filter conditions here
                                if (list[i]['tag'] == 'pizza') {
                                  // Example filter
                                  filteredIndices.add(i);
                                }
                              }

                              // Create filtered lists
                              List<dynamic> filteredList =
                                  filteredIndices.map((i) => list[i]).toList();
                              List<String> filteredKeys =
                                  filteredIndices.map((i) => keys[i]).toList();

                              // List filteredList = list.where((item) {
                              //   return item['tag'] == 'burger';

                              //   //   // Example: Filter by multiple conditions
                              //   //   // return item['category'] == 'desired_category' &&
                              //   //   //        item['price'] < 100;

                              //   //   // Example: Filter by search text
                              //   //   // return item['tag']
                              //   //   //     .toLowerCase()
                              //   //   //     .contains('pizza');
                              // }).toList();

                              return Wrap(
                                spacing: 10, // Horizontal space between items
                                runSpacing: 2, // Vertical space between items
                                children:
                                    List.generate(filteredList.length, (index) {
                                  Map data = filteredList[index] as Map;
                                  // print(data);
                                  String key = filteredKeys[index];
                                  String name = data['name'];
                                  String img = data['img'];
                                  // String tag = data['tag'];
                                  // int itemLimit = data['limit'];
                                  String decsription = data['decsription'];
                                  // bool hasSize = data['hassize'] ?? false;
                                  // bool hassideOrders = data['side'];
                                  // Map sideOrdersList =
                                  // data['sideorderslist'] ?? {};
                                  // Map availableSizes = hasSize
                                  // ? data['availablesizes'] ?? {}
                                  // : {};
                                  // print(key);
                                  Map price = data['price'];
                                  int display_price = price.values
                                      .where((value) => value != 0)
                                      .reduce((min, value) =>
                                          min < value ? min : value);
                                  return SizedBox(
                                    width: MediaQuery.of(context).size.width *
                                        0.45, // slightly less than half to account for spacing
                                    child: InkWell(
                                      onTap: () {
                                        data.addAll({
                                          'cheeze': cheezeprice,
                                          'topping': cheezeprice,
                                          'dipsauce': cheezeprice,
                                        });
                                        show_item_details(context, data);
                                        // print('clicked');
                                        // print(data);
                                        // await Navigator.push(
                                        //     context,
                                        //     MaterialPageRoute(
                                        //         builder: (context) => itempage(
                                        //               side: hassideOrders,
                                        //               sideorderList:
                                        //                   sideOrdersList.keys
                                        //                       .toList(),
                                        //               tag: tag,
                                        //               hasSize: hasSize,
                                        //               itemLimit: itemLimit,
                                        //               img: img,
                                        //               title: name,
                                        //               description: decsription,
                                        //               Cheezeprice: const [],
                                        //               Toppingsprice: const [],
                                        //               Itemprice: price,
                                        //               ID: key,
                                        //               availableSizes:
                                        //                   availableSizes,
                                        //             )));

                                        // Navigator.pop(context);
                                      },
                                      child: CustomCard(
                                        title: name,
                                        favourite:
                                            favouriteItems.containsKey(key),
                                        description: decsription,
                                        img: img,
                                        price: display_price,
                                        addToFavouriteID: key,
                                        full_size: false,
                                        favouritesList: favouriteItems,
                                      ),
                                    ),
                                  );
                                }),
                              );
                            } else {
                              return Center(
                                  child: Padding(
                                padding: const EdgeInsets.only(top: 20),
                                child: CircularProgressIndicator(),
                              ));
                            }
                          },
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Container(
                        color: Colors.red[50],
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  30, 10, 10, 10),
                              child: Row(
                                children: [
                                  Container(
                                    height: 25,
                                    width: 8,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(3),
                                      color: Colors.red,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 7,
                                  ),
                                  Text(
                                    'Hot Deals',
                                    style: TextStyle(
                                      color: isDarkMode ? white : black,
                                      fontFamily: 'Readex Pro',
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      //
                      SingleChildScrollView(
                        child: StreamBuilder(
                          stream: databaseReferenceItems.onValue,
                          builder: (context, AsyncSnapshot snapshot) {
                            if (snapshot.hasData) {
                              // Convert firebase data to list
                              Map<dynamic, dynamic> map =
                                  snapshot.data!.snapshot.value as dynamic;
                              List<dynamic> list = [];
                              list.clear();
                              List<String> keys = [];

                              // Create both lists simultaneously
                              map.forEach((key, value) {
                                list.add(value);
                                keys.add(key.toString());
                              });

                              // Filter both lists together using indices
                              List<int> filteredIndices = [];
                              for (int i = 0; i < list.length; i++) {
                                // Your filter conditions here
                                if (list[i]['tag'] == 'burger') {
                                  // Example filter
                                  filteredIndices.add(i);
                                }
                              }

                              // Create filtered lists
                              List<dynamic> filteredList =
                                  filteredIndices.map((i) => list[i]).toList();
                              List<String> filteredKeys =
                                  filteredIndices.map((i) => keys[i]).toList();

                              return Wrap(
                                spacing: 10, // Horizontal space between items
                                runSpacing: 2, // Vertical space between items
                                children:
                                    List.generate(filteredList.length, (index) {
                                  Map data = filteredList[index] as Map;
                                  String key = filteredKeys[index];
                                  String name = data['name'];
                                  String img = data['img'];
                                  // String tag = data['tag'];
                                  // int itemLimit = data['limit'];
                                  String decsription = data['decsription'];
                                  // bool hasSize = data['hassize'] ?? false;
                                  // bool hassideOrders = data['side'];
                                  // Map sideOrdersList =
                                  data['sideorderslist'] ?? {};
                                  // Map availableSizes = hasSize
                                  //     ? data['availablesizes'] ?? {}
                                  //     : {};
                                  // print('name : ${name} tag :${tag}');
                                  Map price = data['price'];
                                  int display_price = price.values
                                      .where((value) => value != 0)
                                      .reduce((min, value) =>
                                          min < value ? min : value);
                                  return SizedBox(
                                    width: MediaQuery.of(context).size.width *
                                        0.45, // slightly less than half to account for spacing
                                    child: InkWell(
                                      onTap: () async {
                                        data.addAll({
                                          'cheeze': cheezeprice,
                                          'topping': cheezeprice,
                                          'dipsauce': cheezeprice,
                                        });
                                        show_item_details(context, data);
                                        // print('clicked');
                                        // print(data);
                                        // await Navigator.push(
                                        //     context,
                                        //     MaterialPageRoute(
                                        //         builder: (context) => itempage(
                                        //               side: hassideOrders,
                                        //               sideorderList:
                                        //                   sideOrdersList.keys
                                        //                       .toList(),
                                        //               tag: tag,
                                        //               hasSize: hasSize,
                                        //               itemLimit: itemLimit,
                                        //               img: img,
                                        //               title: name,
                                        //               description: decsription,
                                        //               Cheezeprice: const [],
                                        //               Toppingsprice: const [],
                                        //               Itemprice: price,
                                        //               ID: key,
                                        //               availableSizes:
                                        //                   availableSizes,
                                        //             )));

                                        // Navigator.pop(context);
                                      },
                                      child: CustomCard(
                                        title: name,
                                        favourite:
                                            favouriteItems.containsKey(key),
                                        description: decsription,
                                        img: img,
                                        price: display_price,
                                        addToFavouriteID: key,
                                        full_size: false,
                                        favouritesList: favouriteItems,
                                      ),
                                    ),
                                  );
                                }),
                              );
                            } else {
                              return Center(child: CircularProgressIndicator());
                            }
                          },
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
        Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: CustomNavBar(
                fav: favourites, ord: orders, noti: notification, cart: cart)),
      ])),
    );
  }
}
