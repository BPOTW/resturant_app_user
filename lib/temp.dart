// SafeArea(
//       child: Scaffold(
//           backgroundColor: isDarkMode ? background_black : background_white,
//           body: Stack(children: [
//             Padding(
//               padding: const EdgeInsets.only(bottom: 0),
//               child: GestureDetector(
//                 onTap: () {
//                   moved = false;
//                 },
//                 onHorizontalDragUpdate: _onHorizontalDrag,
//                 onHorizontalDragStart: _onHorizontalDragStart,
//                 onHorizontalDragEnd: _onHorizontalDragEnd,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Padding(
//                     //   padding: const EdgeInsets.only(
//                     //     bottom: 1,
//                     //   ),
//                     //   child: Container(
//                     //     decoration: BoxDecoration(
//                     //         border: Border(
//                     //             bottom: BorderSide(
//                     //       color: isDarkMode
//                     //           ? black
//                     //           : const Color.fromARGB(
//                     //               255, 234, 229, 229), //Color(0xFFE2111F)
//                     //       width: 1,
//                     //     ))),
//                     //     child: Row(
//                     //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     //       children: [
//                     //         SizedBox(
//                     //           width: width * 0.8,
//                     //           child: Padding(
//                     //             padding: const EdgeInsets.only(left: 20),
//                     //             child: Column(
//                     //               // mainAxisSize: MainAxisSize.min,
//                     //               mainAxisAlignment:
//                     //                   MainAxisAlignment.spaceEvenly,
//                     //               crossAxisAlignment: CrossAxisAlignment.start,
//                     //               children: [
//                     //                 Text(
//                     //                   'Deliver To',
//                     //                   style: Theme.of(context)
//                     //                       .textTheme
//                     //                       .bodyMedium!
//                     //                       .copyWith(
//                     //                         fontWeight: FontWeight.w500,
//                     //                         fontFamily: 'Readex Pro',
//                     //                         color: isDarkMode
//                     //                             ? Colors.amber
//                     //                             : black, //Color(0xFFE2111F)
//                     //                         fontSize: 16,
//                     //                       ),
//                     //                 ),
//                     //                 GestureDetector(
//                     //                   onTap: () {
//                     //                     // showDialog(
//                     //                     //   context: context,
//                     //                     //   builder: (BuildContext context) {
//                     //                     //     return CustomAddressBox(
//                     //                     //         fname: fname,
//                     //                     //         lname: lname,
//                     //                     //         address: address,
//                     //                     //         phone:
//                     //                     //             phone); // Custom dialog box widget
//                     //                     //   },
//                     //                     // );
//                     //                   },
//                     //                   child: SizedBox(
//                     //                     // width: 165,
//                     //                     child: Row(
//                     //                       mainAxisSize: MainAxisSize.min,
//                     //                       children: [
//                     //                         Expanded(
//                     //                           // constraints:
//                     //                           //     BoxConstraints.loose(Size(130, 30)),
//                     //                           child: Text(
//                     //                             address,
//                     //                             maxLines: 1,
//                     //                             overflow: TextOverflow.ellipsis,
//                     //                             style: Theme.of(context)
//                     //                                 .textTheme
//                     //                                 .bodyMedium!
//                     //                                 .copyWith(
//                     //                                   fontFamily: 'Readex Pro',
//                     //                                   color: isDarkMode
//                     //                                       ? Theme.of(context)
//                     //                                           .secondaryHeaderColor
//                     //                                       : black,
//                     //                                   fontSize: 15,
//                     //                                 ),
//                     //                           ),
//                     //                         ),
//                     //                         Icon(
//                     //                           Icons.arrow_drop_down_rounded,
//                     //                           color: Colors.amber,
//                     //                           size: 29,
//                     //                         ),
//                     //                       ],
//                     //                     ),
//                     //                   ),
//                     //                 ),
//                     //               ],
//                     //             ),
//                     //           ),
//                     //         ),
//                     //         Padding(
//                     //           padding: const EdgeInsets.only(right: 20),
//                     //           child: Row(
//                     //             children: [
//                     //               //favourite icon
//                     //               Padding(
//                     //                 padding: const EdgeInsets.only(right: 0),
//                     //                 child: GestureDetector(
//                     //                     // onTapDown: (details) {
//                     //                     //   setState(() {
//                     //                     //     favouriteIconbutton = red;
//                     //                     //   });
//                     //                     // },
//                     //                     onTapUp: (details) {
//                     //                       // setState(() {
//                     //                       //   favouriteIconbutton = transparent;
//                     //                       // });
//                     //                       Navigator.push(
//                     //                           context,
//                     //                           MaterialPageRoute(
//                     //                               builder: (context) =>
//                     //                                   notifications()));
//                     //                     },
//                     //                     // onTapCancel: () {
//                     //                     //   setState(() {
//                     //                     //     favouriteIconbutton = transparent;
//                     //                     //   });
//                     //                     // },
//                     //                     child: Badge(
//                     //                       isLabelVisible: notification != 0,
//                     //                       label: Text(
//                     //                         '$notification',
//                     //                         style: TextStyle(
//                     //                             color: white,
//                     //                             fontSize: 10,
//                     //                             fontWeight: FontWeight.w500),
//                     //                       ),
//                     //                       child: CustomButton(
//                     //                         icon: Icons.notifications_outlined,
//                     //                         iconColor: isDarkMode
//                     //                             ? white
//                     //                             : Color.fromARGB(
//                     //                                 255, 79, 98, 106),
//                     //                         width: 40,
//                     //                         size: 26,
//                     //                         height: 0,
//                     //                         borderColor: transparent,
//                     //                         fillColor: favouriteIconbutton,
//                     //                       ),
//                     //                     )),
//                     //               ),
//                     //               //orders icon
//                     //               // GestureDetector(
//                     //               //   onTapDown: (details) {
//                     //               //     setState(() {
//                     //               //       ordersIconbutton = red;
//                     //               //     });
//                     //               //   },
//                     //               //   onTapUp: (details) {
//                     //               //     setState(() {
//                     //               //       ordersIconbutton = transparent;
//                     //               //     });
//                     //               //     Navigator.push(
//                     //               //         context,
//                     //               //         MaterialPageRoute(
//                     //               //             builder: (context) =>
//                     //               //                 OrdersHistory()));
//                     //               //   },
//                     //               //   onTapCancel: () {
//                     //               //     setState(() {
//                     //               //       ordersIconbutton = transparent;
//                     //               //     });
//                     //               //   },
//                     //               //   child: Padding(
//                     //               //       padding: const EdgeInsets.only(right: 0),
//                     //               //       child: badges.Badge(
//                     //               //         showBadge: favourites != 0,
//                     //               //         badgeContent: Text(
//                     //               //           '$orders',
//                     //               //           style: TextStyle(
//                     //               //               color: white,
//                     //               //               fontSize: 10,
//                     //               //               fontWeight: FontWeight.w500),
//                     //               //         ),
//                     //               //         child: CustomButton(
//                     //               //           icon: Icons.calendar_today_rounded,
//                     //               //           iconColor: Colors.white,
//                     //               //           width: 40,
//                     //               //           size: 20,
//                     //               //           height: 0,
//                     //               //           borderColor: transparent,
//                     //               //           fillColor: ordersIconbutton,
//                     //               //         ),
//                     //               //       )),
//                     //               // ),
//                     //               // //cart icon
//                     //               // GestureDetector(
//                     //               //   onTapDown: (details) {
//                     //               //     setState(() {
//                     //               //       cartIconbutton = red;
//                     //               //     });
//                     //               //   },
//                     //               //   onTapUp: (details) {
//                     //               //     setState(() {
//                     //               //       cartIconbutton = transparent;
//                     //               //     });
//                     //               //     Navigator.push(
//                     //               //         context,
//                     //               //         MaterialPageRoute(
//                     //               //             builder: (context) => Checkout()));
//                     //               //   },
//                     //               //   onTapCancel: () {
//                     //               //     setState(() {
//                     //               //       cartIconbutton = transparent;
//                     //               //     });
//                     //               //   },
//                     //               //   child: badges.Badge(
//                     //               //     badgeContent: Text('$cart',
//                     //               //         style: TextStyle(
//                     //               //             color: white,
//                     //               //             fontSize: 10,
//                     //               //             fontWeight: FontWeight.w500)),
//                     //               //     showBadge: cart != 0,
//                     //               //     child: CustomButton(
//                     //               //       icon: Icons.shopping_bag_rounded,
//                     //               //       iconColor: Colors.white,
//                     //               //       width: 40,
//                     //               //       size: 20,
//                     //               //       height: 0,
//                     //               //       borderColor: transparent,
//                     //               //       fillColor: cartIconbutton,
//                     //               //     ),
//                     //               //   ),
//                     //               // ),
//                     //             ],
//                     //           ),
//                     //         ),
//                     //       ],
//                     //     ),
//                     //   ),
//                     // ),
//                     Expanded(
//                       child: SingleChildScrollView(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             // Padding(
//                             //   padding: const EdgeInsets.only(
//                             //       top: 5, bottom: 0, left: 5, right: 5),
//                             //   child: Container(
//                             //     //Promo container
//                             //     height: 150,
//                             //     width: MediaQuery.of(context).size.width - 40,
//                             //     decoration: BoxDecoration(
//                             //       color: isDarkMode
//                             //           ? background_black
//                             //           : background_white,
//                             //     ),

//                             //     child: ClipRRect(
//                             //         borderRadius: BorderRadius.circular(10),
//                             //         child: const ImageSlider()),
//                             //   ),
//                             // ),
//                             // //
//                             // Column(
//                             //   mainAxisSize: MainAxisSize.max,
//                             //   children: [
//                             //     Padding(
//                             //       padding: EdgeInsetsDirectional.fromSTEB(
//                             //           20, 15, 0, 0),
//                             //       child: Row(
//                             //         mainAxisSize: MainAxisSize.max,
//                             //         children: [
//                             //           Text(
//                             //             'Delivering Deliciousness',
//                             //             style: TextStyle(
//                             //               color:
//                             //                   isDarkMode ? white : Colors.amber,
//                             //               fontFamily: 'Readex Pro',
//                             //               fontSize: 20,
//                             //               fontWeight: FontWeight.w600,
//                             //             ),
//                             //           ),
//                             //         ],
//                             //       ),
//                             //     ),
//                             //     Padding(
//                             //       padding: EdgeInsetsDirectional.fromSTEB(
//                             //           20, 0, 0, 0),
//                             //       child: Row(
//                             //         mainAxisSize: MainAxisSize.max,
//                             //         children: [
//                             //           Text(
//                             //             'to',
//                             //             style: TextStyle(
//                             //               color:
//                             //                   isDarkMode ? white : Colors.amber,
//                             //               fontFamily: 'Readex Pro',
//                             //               fontSize: 20,
//                             //               fontWeight: FontWeight.w600,
//                             //             ),
//                             //           ),
//                             //           Padding(
//                             //             padding: EdgeInsetsDirectional.fromSTEB(
//                             //                 5, 0, 0, 0),
//                             //             child: Text(
//                             //               'Your Doorsteps',
//                             //               style: TextStyle(
//                             //                 fontFamily: 'Readex Pro',
//                             //                 color: red,
//                             //                 fontSize: 20,
//                             //                 fontWeight: FontWeight.bold,
//                             //               ),
//                             //             ),
//                             //           ),
//                             //         ],
//                             //       ),
//                             //     ),
//                             //   ],
//                             // ),
//                             // //
//                             // Padding(
//                             //   padding: const EdgeInsets.only(
//                             //       top: 20, bottom: 10, left: 20, right: 20),
//                             //   child: Container(
//                             //       alignment: Alignment.center,
//                             //       // height: 195,
//                             //       width:
//                             //           MediaQuery.of(context).size.width * 0.90,
//                             //       color: Color.fromARGB(0, 3, 3, 3),
//                             //       child: Wrap(
//                             //         direction: Axis.horizontal,
//                             //         spacing: 15,
//                             //         runSpacing: 15,
//                             //         children: const [
//                             //           CustomCatagoryButonv2(
//                             //               PaddingToptitle: 5,
//                             //               titleColor:
//                             //                   Color.fromARGB(255, 79, 98, 106),
//                             //               size: 60,
//                             //               fillColor: red,
//                             //               img: 'assets/images/pizza.png',
//                             //               title: 'Pizza'),
//                             //           CustomCatagoryButonv2(
//                             //               PaddingToptitle: 5,
//                             //               titleColor:
//                             //                   Color.fromARGB(255, 79, 98, 106),
//                             //               size: 60,
//                             //               fillColor: red,
//                             //               img: 'assets/images/burger1.png',
//                             //               title: 'Burger'),
//                             //           // CustomCatagoryButonv2(
//                             //           //     PaddingToptitle: 5,
//                             //           //     titleColor:
//                             //           //         Color.fromARGB(255, 48, 59, 64),
//                             //           //     size: 50,
//                             //           //     fillColor: red,
//                             //           //     img: 'assets/imgs/sandwich.png',
//                             //           //     title: 'Sandwich'),
//                             //           // CustomCatagoryButonv2(
//                             //           //     PaddingToptitle: 5,
//                             //           //     titleColor:
//                             //           //         Color.fromARGB(255, 48, 59, 64),
//                             //           //     size: 50,
//                             //           //     fillColor: red,
//                             //           //     img: 'assets/imgs/chicken-leg.png',
//                             //           //     title: 'Fried Chicken'),
//                             //           CustomCatagoryButonv2(
//                             //               PaddingToptitle: 5,
//                             //               titleColor:
//                             //                   Color.fromARGB(255, 79, 98, 106),
//                             //               size: 60,
//                             //               fillColor: red,
//                             //               img: 'assets/images/fries.png',
//                             //               title: 'Fries'),
//                             //           CustomCatagoryButonv2(
//                             //               PaddingToptitle: 5,
//                             //               titleColor:
//                             //                   Color.fromARGB(255, 79, 98, 106),
//                             //               size: 60,
//                             //               fillColor: red,
//                             //               img: 'assets/images/icecream.png',
//                             //               title: 'Ice cream'),
//                             //           CustomCatagoryButonv2(
//                             //               PaddingToptitle: 5,
//                             //               titleColor:
//                             //                   Color.fromARGB(255, 79, 98, 106),
//                             //               size: 60,
//                             //               fillColor: red,
//                             //               img: 'assets/images/sprite.png',
//                             //               title: 'Drinks'),
//                             //           // CustomCatagoryButonv2(
//                             //           //     PaddingToptitle: 5,
//                             //           //     titleColor:
//                             //           //         Color.fromARGB(255, 48, 59, 64),
//                             //           //     size: 50,
//                             //           //     fillColor: red,
//                             //           //     img: 'assets/imgs/spaguetti.png',
//                             //           //     title: 'Pasta'),
//                             //         ],
//                             //       )),
//                             // ),
//                             // //
//                             // Container(
//                             //   color: Colors.amber[50],
//                             //   child: Row(
//                             //     mainAxisAlignment: MainAxisAlignment.start,
//                             //     children: [
//                             //       Padding(
//                             //         padding: EdgeInsetsDirectional.fromSTEB(
//                             //             30, 10, 10, 10),
//                             //         child: Row(
//                             //           children: [
//                             //             Container(
//                             //               height: 25,
//                             //               width: 8,
//                             //               decoration: BoxDecoration(
//                             //                 borderRadius:
//                             //                     BorderRadius.circular(3),
//                             //                 color: Colors.amber,
//                             //               ),
//                             //             ),
//                             //             SizedBox(
//                             //               width: 7,
//                             //             ),
//                             //             Text(
//                             //               'Hot Deals',
//                             //               style: TextStyle(
//                             //                 color: isDarkMode ? white : black,
//                             //                 fontFamily: 'Readex Pro',
//                             //                 fontSize: 20,
//                             //                 fontWeight: FontWeight.w500,
//                             //               ),
//                             //             ),
//                             //           ],
//                             //         ),
//                             //       ),
//                             //     ],
//                             //   ),
//                             // ),
//                             //items
//                             // Wrap(
//                             //   children: [
//                             //   FirebaseAnimatedList(
//                             //     defaultChild: DefaultCard(
//                             //       width:
//                             //           MediaQuery.of(context).size.width * 0.83,
//                             //     ),
//                             //     shrinkWrap: true,
//                             //     physics: NeverScrollableScrollPhysics(),
//                             //     scrollDirection: Axis.vertical,
//                             //     query: databaseReferenceItems,
//                             //     itemBuilder: (BuildContext context,
//                             //         DataSnapshot snapshot,
//                             //         Animation<double> animation,
//                             //         index) {
//                             //       Map data = snapshot.value as Map;
//                             //       String key = snapshot.key ?? 'Null';
//                             //       String name = data['name'];
//                             //       String img = data['img'];
//                             //       String tag = data['tag'];
//                             //       int itemLimit = data['limit'];
//                             //       String decsription = data['decsription'];
//                             //       bool hasSize = data['hassize'] ?? false;
//                             //       bool hassideOrders = data['side'];
//                             //       Map sideOrdersList =
//                             //           data['sideorderslist'] ?? {};
//                             //       Map availableSizes = hasSize
//                             //           ? data['availablesizes'] ?? {}
//                             //           : {};
//                             //       // print(img);
//                             //       Map price = data['price'];

//                             //       if (tag ==
//                             //           currentTag
//                             //               .toLowerCase()
//                             //               .replaceAll('-', '')) {
//                             //         return GestureDetector(
//                             //           onTap: () async {
//                             //             // print('clicked');
//                             //             // print(data);
//                             //             await Navigator.push(
//                             //                 context,
//                             //                 MaterialPageRoute(
//                             //                     builder: (context) => itempage(
//                             //                           side: hassideOrders,
//                             //                           sideorderList:
//                             //                               sideOrdersList.keys
//                             //                                   .toList(),
//                             //                           tag: tag,
//                             //                           hasSize: hasSize,
//                             //                           itemLimit: itemLimit,
//                             //                           img: img,
//                             //                           title: name,
//                             //                           description: decsription,
//                             //                           Cheezeprice: const [],
//                             //                           Toppingsprice: const [],
//                             //                           Itemprice: price,
//                             //                           ID: key,
//                             //                           availableSizes:
//                             //                               availableSizes,
//                             //                         )));

//                             //             // Navigator.pop(context);
//                             //           },
//                             //           child: CustomCard(
//                             //             title: name,
//                             //             favourite:
//                             //                 favouriteItems.containsKey(key),
//                             //             description: decsription,
//                             //             img: img,
//                             //             addToFavouriteID: key,
//                             //             full_size: false,
//                             //             favouritesList: favouriteItems,
//                             //           ),
//                             //         );
//                             //       } else {
//                             //         return Container();
//                             //       }
//                             //     },
//                             //   ),
//                             // ]
//                             // ),
//                             //----
//                             const SizedBox(
//                               height: 50,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
            // Positioned(
            //     bottom: 0,
            //     left: 0,
            //     right: 0,
            //     child: CustomNavBar(
            //         fav: favourites,
            //         ord: orders,
            //         noti: notification,
            //         cart: cart))
//           ])),
//     );
  

  // Scaffold(
  //     body: SafeArea(
  //         child: Stack(children: [
  //       Padding(
  //         padding: const EdgeInsets.only(bottom: 60),
  //         child: Column(
  //           children: [
  //             Padding(
  //               padding: const EdgeInsets.only(
  //                 bottom: 1,
  //               ),
  //               child: Container(
  //                 decoration: BoxDecoration(
  //                     border: Border(
  //                         bottom: BorderSide(
  //                   color: isDarkMode
  //                       ? black
  //                       : const Color.fromARGB(
  //                           255, 234, 229, 229), //Color(0xFFE2111F)
  //                   width: 1,
  //                 ))),
  //                 child: Row(
  //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                   children: [
  //                     SizedBox(
  //                       width: width * 0.8,
  //                       child: Padding(
  //                         padding: const EdgeInsets.only(left: 20),
  //                         child: Column(
  //                           // mainAxisSize: MainAxisSize.min,
  //                           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //                           crossAxisAlignment: CrossAxisAlignment.start,
  //                           children: [
  //                             Text(
  //                               'Deliver To',
  //                               style: Theme.of(context)
  //                                   .textTheme
  //                                   .bodyMedium!
  //                                   .copyWith(
  //                                     fontWeight: FontWeight.w500,
  //                                     fontFamily: 'Readex Pro',
  //                                     color: isDarkMode
  //                                         ? Colors.amber
  //                                         : black, //Color(0xFFE2111F)
  //                                     fontSize: 16,
  //                                   ),
  //                             ),
  //                             SizedBox(
  //                               // width: 165,
  //                               child: Row(
  //                                 mainAxisSize: MainAxisSize.min,
  //                                 children: [
  //                                   Expanded(
  //                                     // constraints:
  //                                     //     BoxConstraints.loose(Size(130, 30)),
  //                                     child: Text(
  //                                       address,
  //                                       maxLines: 1,
  //                                       overflow: TextOverflow.ellipsis,
  //                                       style: Theme.of(context)
  //                                           .textTheme
  //                                           .bodyMedium!
  //                                           .copyWith(
  //                                             fontFamily: 'Readex Pro',
  //                                             color: isDarkMode
  //                                                 ? Theme.of(context)
  //                                                     .secondaryHeaderColor
  //                                                 : black,
  //                                             fontSize: 15,
  //                                           ),
  //                                     ),
  //                                   ),
  //                                 ],
  //                               ),
  //                             ),
  //                           ],
  //                         ),
  //                       ),
  //                     ),
  //                     Padding(
  //                       padding: const EdgeInsets.only(right: 20),
  //                       child: Row(
  //                         children: [
  //                           //favourite icon
  //                           Padding(
  //                             padding: const EdgeInsets.only(right: 0),
  //                             child: GestureDetector(
  //                                 onTapUp: (details) {
  //                                   Navigator.push(
  //                                       context,
  //                                       MaterialPageRoute(
  //                                           builder: (context) =>
  //                                               notifications()));
  //                                 },
  //                                 child: Badge(
  //                                   isLabelVisible: notification != 0,
  //                                   label: Text(
  //                                     '$notification',
  //                                     style: TextStyle(
  //                                         color: white,
  //                                         fontSize: 10,
  //                                         fontWeight: FontWeight.w500),
  //                                   ),
  //                                   child: CustomButton(
  //                                     icon: Icons.notifications_outlined,
  //                                     iconColor: isDarkMode
  //                                         ? white
  //                                         : Color.fromARGB(255, 79, 98, 106),
  //                                     width: 40,
  //                                     size: 26,
  //                                     height: 0,
  //                                     borderColor: transparent,
  //                                     fillColor: favouriteIconbutton,
  //                                   ),
  //                                 )),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //             ),
  //             Expanded(
  //               child: SingleChildScrollView(
  //                 child: Column(
  //                   mainAxisSize: MainAxisSize.max,
  //                   children: [
  //                     Padding(
  //                       padding: const EdgeInsets.only(
  //                           top: 5, bottom: 0, left: 5, right: 5),
  //                       child: Container(
  //                         //Promo container
  //                         height: 150,
  //                         width: MediaQuery.of(context).size.width - 40,
  //                         decoration: BoxDecoration(
  //                           color: isDarkMode
  //                               ? background_black
  //                               : background_white,
  //                         ),

  //                         child: ClipRRect(
  //                             borderRadius: BorderRadius.circular(10),
  //                             child: const ImageSlider()),
  //                       ),
  //                     ),
  //                     //
  //                     Column(
  //                       mainAxisSize: MainAxisSize.max,
  //                       children: [
  //                         Padding(
  //                           padding:
  //                               EdgeInsetsDirectional.fromSTEB(20, 15, 0, 0),
  //                           child: Row(
  //                             mainAxisSize: MainAxisSize.max,
  //                             children: [
  //                               Text(
  //                                 'Delivering Deliciousness',
  //                                 style: TextStyle(
  //                                   color: isDarkMode ? white : Colors.amber,
  //                                   fontFamily: 'Readex Pro',
  //                                   fontSize: 20,
  //                                   fontWeight: FontWeight.w600,
  //                                 ),
  //                               ),
  //                             ],
  //                           ),
  //                         ),
  //                         Padding(
  //                           padding:
  //                               EdgeInsetsDirectional.fromSTEB(20, 0, 0, 0),
  //                           child: Row(
  //                             mainAxisSize: MainAxisSize.max,
  //                             children: [
  //                               Text(
  //                                 'to',
  //                                 style: TextStyle(
  //                                   color: isDarkMode ? white : Colors.amber,
  //                                   fontFamily: 'Readex Pro',
  //                                   fontSize: 20,
  //                                   fontWeight: FontWeight.w600,
  //                                 ),
  //                               ),
  //                               Padding(
  //                                 padding: EdgeInsetsDirectional.fromSTEB(
  //                                     5, 0, 0, 0),
  //                                 child: Text(
  //                                   'Your Doorsteps',
  //                                   style: TextStyle(
  //                                     fontFamily: 'Readex Pro',
  //                                     color: red,
  //                                     fontSize: 20,
  //                                     fontWeight: FontWeight.bold,
  //                                   ),
  //                                 ),
  //                               ),
  //                             ],
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                     //
  //                     Padding(
  //                       padding: const EdgeInsets.only(
  //                           top: 20, bottom: 10, left: 20, right: 20),
  //                       child: Container(
  //                           alignment: Alignment.center,
  //                           // height: 195,
  //                           width: MediaQuery.of(context).size.width * 0.90,
  //                           color: Color.fromARGB(0, 3, 3, 3),
  //                           child: Wrap(
  //                             direction: Axis.horizontal,
  //                             spacing: 15,
  //                             runSpacing: 15,
  //                             children: const [
  //                               CustomCatagoryButonv2(
  //                                   PaddingToptitle: 5,
  //                                   titleColor:
  //                                       Color.fromARGB(255, 79, 98, 106),
  //                                   size: 60,
  //                                   fillColor: red,
  //                                   img: 'assets/images/pizza.png',
  //                                   title: 'Pizza'),
  //                               CustomCatagoryButonv2(
  //                                   PaddingToptitle: 5,
  //                                   titleColor:
  //                                       Color.fromARGB(255, 79, 98, 106),
  //                                   size: 60,
  //                                   fillColor: red,
  //                                   img: 'assets/images/burger1.png',
  //                                   title: 'Burger'),
  //                               CustomCatagoryButonv2(
  //                                   PaddingToptitle: 5,
  //                                   titleColor:
  //                                       Color.fromARGB(255, 79, 98, 106),
  //                                   size: 60,
  //                                   fillColor: red,
  //                                   img: 'assets/images/fries.png',
  //                                   title: 'Fries'),
  //                               CustomCatagoryButonv2(
  //                                   PaddingToptitle: 5,
  //                                   titleColor:
  //                                       Color.fromARGB(255, 79, 98, 106),
  //                                   size: 60,
  //                                   fillColor: red,
  //                                   img: 'assets/images/icecream.png',
  //                                   title: 'Ice cream'),
  //                               CustomCatagoryButonv2(
  //                                   PaddingToptitle: 5,
  //                                   titleColor:
  //                                       Color.fromARGB(255, 79, 98, 106),
  //                                   size: 60,
  //                                   fillColor: red,
  //                                   img: 'assets/images/sprite.png',
  //                                   title: 'Drinks'),
  //                             ],
  //                           )),
  //                     ),
  //                     //
  //                     Container(
  //                       color: Colors.amber[50],
  //                       child: Row(
  //                         mainAxisAlignment: MainAxisAlignment.start,
  //                         children: [
  //                           Padding(
  //                             padding: EdgeInsetsDirectional.fromSTEB(
  //                                 30, 10, 10, 10),
  //                             child: Row(
  //                               children: [
  //                                 Container(
  //                                   height: 25,
  //                                   width: 8,
  //                                   decoration: BoxDecoration(
  //                                     borderRadius: BorderRadius.circular(3),
  //                                     color: Colors.amber,
  //                                   ),
  //                                 ),
  //                                 SizedBox(
  //                                   width: 7,
  //                                 ),
  //                                 Text(
  //                                   'Hot Deals',
  //                                   style: TextStyle(
  //                                     color: isDarkMode ? white : black,
  //                                     fontFamily: 'Readex Pro',
  //                                     fontSize: 20,
  //                                     fontWeight: FontWeight.w500,
  //                                   ),
  //                                 ),
  //                               ],
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                     //
  //                     SizedBox(
  //                       child: Wrap(
  //                           direction: Axis.horizontal,
  //                           spacing: 8, // Horizontal space between items
  //                           runSpacing: 8,
  //                           children: [
  //                             FirebaseAnimatedList(
  //                               defaultChild: DefaultCard(
  //                                 width:
  //                                     MediaQuery.of(context).size.width * 0.83,
  //                               ),
  //                               shrinkWrap: true,
  //                               physics: NeverScrollableScrollPhysics(),
  //                               scrollDirection: Axis.vertical,
  //                               query: databaseReferenceItems,
  //                               itemBuilder: (BuildContext context,
  //                                   DataSnapshot snapshot,
  //                                   Animation<double> animation,
  //                                   index) {
  //                                 Map data = snapshot.value as Map;
  //                                 String key = snapshot.key ?? 'Null';
  //                                 String name = data['name'];
  //                                 String img = data['img'];
  //                                 String tag = data['tag'];
  //                                 int itemLimit = data['limit'];
  //                                 String decsription = data['decsription'];
  //                                 bool hasSize = data['hassize'] ?? false;
  //                                 bool hassideOrders = data['side'];
  //                                 Map sideOrdersList =
  //                                     data['sideorderslist'] ?? {};
  //                                 Map availableSizes = hasSize
  //                                     ? data['availablesizes'] ?? {}
  //                                     : {};
  //                                 // print(img);
  //                                 Map price = data['price'];

  //                                 if (tag ==
  //                                     currentTag
  //                                         .toLowerCase()
  //                                         .replaceAll('-', '')) {
  //                                   return FractionallySizedBox(
  //                                     widthFactor: 0.5,
  //                                     child: GestureDetector(
  //                                       onTap: () async {
  //                                         // print('clicked');
  //                                         // print(data);
  //                                         await Navigator.push(
  //                                             context,
  //                                             MaterialPageRoute(
  //                                                 builder: (context) =>
  //                                                     itempage(
  //                                                       side: hassideOrders,
  //                                                       sideorderList:
  //                                                           sideOrdersList.keys
  //                                                               .toList(),
  //                                                       tag: tag,
  //                                                       hasSize: hasSize,
  //                                                       itemLimit: itemLimit,
  //                                                       img: img,
  //                                                       title: name,
  //                                                       description:
  //                                                           decsription,
  //                                                       Cheezeprice: const [],
  //                                                       Toppingsprice: const [],
  //                                                       Itemprice: price,
  //                                                       ID: key,
  //                                                       availableSizes:
  //                                                           availableSizes,
  //                                                     )));

  //                                         // Navigator.pop(context);
  //                                       },
  //                                       child: Container(
  //                                         width: 200,
  //                                         height: 200,
  //                                         color: Colors.amber,
  //                                       ),
  //                                     ),
  //                                   );
  //                                 } else {
  //                                   return Container();
  //                                 }
  //                               },
  //                             ),
  //                           ]),
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //             )
  //           ],
  //         ),
  //       ),
  //       Positioned(
  //           bottom: 0,
  //           left: 0,
  //           right: 0,
  //           child: CustomNavBar(
  //               fav: favourites, ord: orders, noti: notification, cart: cart)),
  //     ])),
  //   );
  