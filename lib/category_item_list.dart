// import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'colors.dart';
import 'custom_widgets.dart';
// import 'favourites.dart';
import 'references.dart';

// final DatabaseReference databaseReferenceItems =
//     FirebaseDatabase.instance.ref().child('items');

class category_item_list extends StatefulWidget {
  final tag;
  const category_item_list({super.key, required this.tag});

  @override
  State<category_item_list> createState() => _category_item_listState();
}

class _category_item_listState extends State<category_item_list> {
  Map favouriteItems = {};
  int favourites = 0;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: background_white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: MediaQuery.of(context).size.width,
                height: 50,
                decoration: const BoxDecoration(
                    color: white,
                    border: Border(
                        bottom: BorderSide(
                      color: Colors.black12,
                      width: 1,
                    ))),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 20,
                        color: black,
                      ),
                    ),
                    Text(
                      widget.tag.toString()[0].toUpperCase() +
                          widget.tag.toString().substring(1),
                      style: const TextStyle(
                          color: black,
                          fontSize: 18,
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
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
                          if (list[i]['tag'] == widget.tag.toString()) {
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
                          runSpacing: 10, // Vertical space between items
                          alignment: WrapAlignment.center,
                          direction: Axis.horizontal,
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
                                .reduce(
                                    (min, value) => min < value ? min : value);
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
                                  //                   sideOrdersList.keys.toList(),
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
                                  //               availableSizes: availableSizes,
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
                        return SizedBox(
                            height: MediaQuery.of(context).size.height,
                            width: MediaQuery.of(context).size.width,
                            child: Center(child: CircularProgressIndicator()));
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
