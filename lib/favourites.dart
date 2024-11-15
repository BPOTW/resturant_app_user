// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
// import 'package:resturant_app/main.dart';
import 'references.dart';
import 'custom_widgets.dart';
import 'colors.dart';
// import 'package:firebase_database/ui/firebase_animated_list.dart';
// import 'package:firebase_database/firebase_database.dart';

// import 'itemPage.dart';

// final DatabaseReference databaseReferenceItems =
//     FirebaseDatabase.instance.ref().child('items');
// final DatabaseReference databaseReferenceFavourites =
//     FirebaseDatabase.instance.ref().child('users/03006884579/favourites');

class Favourites extends StatefulWidget {
  const Favourites({super.key});

  @override
  FavouritesState createState() => FavouritesState();
}

class FavouritesState extends State<Favourites> {
  Map favouriteItems = {};
  @override
  void setState(VoidCallback fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  @override
  void initState() {
    super.initState();
    //get cheeze price
    databaseReferenceFavourites.onValue.listen((event) {
      var data = event.snapshot.value ?? {};
      // print(data);
      setState(() {
        favouriteItems = data as Map<dynamic, dynamic>;
      });
      // print(favouriteItems);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          isDarkMode ? Color.fromARGB(255, 12, 12, 12) : background_white,
      body: SafeArea(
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
                  padding: const EdgeInsets.only(left: 20, top: 10),
                  child: Text('Favourites',
                      style: TextStyle(
                          color: isDarkMode ? white : black,
                          fontSize: 22,
                          fontWeight: FontWeight.w500)),
                )
              ],
            ),
            SizedBox(
              height: 10,
            ),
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
                      if (favouriteItems.containsKey(keys[i])) {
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
                      children: List.generate(filteredList.length, (index) {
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
                        // Map sideOrdersList = data['sideorderslist'] ?? {};
                        // Map availableSizes =
                        //     hasSize ? data['availablesizes'] ?? {} : {};
                        // print(key);
                        Map price = data['price'];
                        int display_price = price.values
                            .where((value) => value != 0)
                            .reduce((min, value) => min < value ? min : value);
                        return SizedBox(
                          width: MediaQuery.of(context).size.width *
                              0.45, // slightly less than half to account for spacing
                          child: InkWell(
                            onTap: () {
                              Map data = list[index] as Map;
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
                              favourite: favouriteItems.containsKey(key),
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
            // availableFavouriteItems = true;
            Visibility(
              visible: favouriteItems.length == 1,
              child: SizedBox(
                width: double.infinity,
                height: MediaQuery.of(context).size.height,
                child: Center(
                    child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.7,
                  child: Text(
                    "Looks like there's nothing here. Add items to populate this page.",
                    style: TextStyle(
                        color: secondaryTextColor,
                        fontSize: 17,
                        fontWeight: FontWeight.w500),
                  ),
                )),
              ),
            ),

            SizedBox(
              height: 20,
            )
          ],
        ),
      )),
    );
  }
}
