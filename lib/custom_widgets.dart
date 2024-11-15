// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, camel_case_types, non_constant_identifier_names

import 'dart:async';
// import 'dart:math';
// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'profile.dart';
import 'references.dart';
import 'category_item_list.dart';
import 'colors.dart';
import 'package:carousel_slider/carousel_slider.dart';
// import 'package:firebase_database/firebase_database.dart';
import 'main.dart';
import 'favourites.dart';
import 'check_out.dart';
import 'order_history.dart';

// final DatabaseReference databaseReferenceUser =
//     FirebaseDatabase.instance.ref().child('users/03006884579');

int cheezeprice = 0;
int toppingprice = 0;
int dipprice = 0;

Future infoBox(BuildContext context, String message) {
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
                child: Text(message,
                    style: const TextStyle(
                        color: white,
                        fontWeight: FontWeight.w500,
                        fontSize: 15)),
              ),
            )),
      );
    },
  );
}

class CustomButton extends StatefulWidget {
  final Color borderColor;
  final Color fillColor;
  final Color iconColor;
  final double width;
  final double? fill;
  final double height;
  final double? size;
  final IconData icon;

  const CustomButton({
    super.key,
    required this.borderColor,
    required this.fillColor,
    required this.width,
    required this.height,
    required this.icon,
    this.size,
    this.fill,
    required this.iconColor,
  });

  @override
  CustomButtonState createState() => CustomButtonState();
}

class CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
        width: widget.width,
        height: widget.width,
        decoration: BoxDecoration(
            border: Border.all(
              color: widget.borderColor,
              width: 1.0,
            ),
            borderRadius: BorderRadius.circular(35),
            color: widget.fillColor),
        child: Icon(
          widget.icon,
          fill: widget.fill,
          color: widget.iconColor,
          size: widget.size,
        ));
  }
}

class CustomCatagoryButon extends StatefulWidget {
  final String img;
  final Color fillColor;
  final String title;
  final double width;
  final double? radius;
  final double? size;
  final double? PaddingTopimg;
  final double? PaddingToptitle;
  final double fontsize;

  const CustomCatagoryButon(
      {super.key,
      required this.width,
      required this.fillColor,
      required this.img,
      this.radius,
      this.size,
      this.fontsize = 14,
      this.PaddingTopimg,
      this.PaddingToptitle,
      required this.title});

  @override
  CustomCatagoryButonState createState() => CustomCatagoryButonState();
}

class CustomCatagoryButonState extends State<CustomCatagoryButon> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return // Generated code for this Container Widget...
        Container(
      constraints: BoxConstraints(
        minWidth: 55,
        minHeight: 95,
        maxWidth: widget.width,
        maxHeight: 95,
      ),
      decoration: BoxDecoration(
        color: widget.fillColor,
        boxShadow: const [
          BoxShadow(
            blurRadius: 4,
            color: Color(0x33000000),
            offset: Offset(0, 2),
          )
        ],
        borderRadius: BorderRadius.circular(widget.radius ?? 55),
      ),
      alignment: const AlignmentDirectional(0, 0),
      child: Padding(
        padding:
            EdgeInsetsDirectional.fromSTEB(0, widget.PaddingTopimg ?? 10, 0, 0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(35),
              child: Image.asset(
                widget.img,
                width: widget.size ?? 40,
                height: widget.size ?? 40,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(
                  0, widget.PaddingToptitle ?? 10, 0, 0),
              child: Text(
                widget.title,
                style: TextStyle(
                  fontFamily: 'Readex Pro',
                  color: const Color.fromARGB(255, 255, 255, 255),
                  fontSize: widget.fontsize,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomCatagoryButonv2 extends StatefulWidget {
  final String img;
  final Color fillColor;
  final Color titleColor;
  final String title;
  final String tag;
  final double? size;
  final double? PaddingTopimg;
  final double? PaddingToptitle;
  final double fontsize;

  const CustomCatagoryButonv2(
      {super.key,
      required this.fillColor,
      required this.img,
      required this.tag,
      this.titleColor = white,
      this.size,
      this.fontsize = 14,
      this.PaddingTopimg,
      this.PaddingToptitle,
      required this.title});

  @override
  CustomCatagoryButonv2State createState() => CustomCatagoryButonv2State();
}

class CustomCatagoryButonv2State extends State<CustomCatagoryButonv2> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return // Generated code for this Container Widget...
        InkWell(
      onTap: () {
        print(widget.tag);
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => category_item_list(
                      tag: widget.tag,
                    )));
      },
      child: Padding(
        padding:
            EdgeInsetsDirectional.fromSTEB(0, widget.PaddingTopimg ?? 10, 0, 0),
        child: Column(
          // mainAxisSize: MainAxisSize.max,
          children: [
            Image.asset(
              widget.img,
              width: widget.size ?? 40,
              height: widget.size ?? 40,
              // fit: BoxFit.cover,
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(
                  0, widget.PaddingToptitle ?? 10, 0, 0),
              child: Text(
                widget.title,
                style: TextStyle(
                  fontFamily: 'Readex Pro',
                  color: widget.titleColor,
                  fontSize: widget.fontsize,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomCard extends StatefulWidget {
  final String title;
  final String description;
  final String img;
  final String addToFavouriteID;
  final bool full_size;
  final bool favourite;
  final int price;
  final Map favouritesList;

  const CustomCard({
    super.key,
    required this.title,
    required this.description,
    required this.img,
    required this.price,
    required this.addToFavouriteID,
    required this.favourite,
    this.full_size = true,
    required this.favouritesList,
  });

  @override
  CustomCardState createState() => CustomCardState();
}

class CustomCardState extends State<CustomCard> {
  @override
  void setState(VoidCallback fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
          left: widget.full_size ? 30 : 0,
          right: widget.full_size ? 30 : 0,
          top: 10),
      child: Material(
        color: Colors.transparent,
        elevation: 4,
        surfaceTintColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Container(
            width: widget.full_size
                ? MediaQuery.of(context).size.width * 0.7
                : double.infinity,
            height: widget.full_size ? 290 : 210,
            decoration: BoxDecoration(
              color: Color(0xffFEFEFE),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                width: 1,
                color: Colors.transparent,
              ),
            ),
            child: Stack(children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 15),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        'https://firebasestorage.googleapis.com/v0/b/fir-b18fc.appspot.com/o/${widget.img}.png?alt=media',
                        width: widget.full_size
                            ? MediaQuery.of(context).size.width
                            : 80,
                        height: widget.full_size
                            ? MediaQuery.of(context).size.height * 0.20
                            : 80,
                        fit: BoxFit.contain,
                        loadingBuilder: (BuildContext context, Widget child,
                            ImageChunkEvent? loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Padding(
                            padding: const EdgeInsets.all(10.0),
                            child:
                                Stack(alignment: Alignment.center, children: [
                              // SizedBox(
                              //   width: MediaQuery.of(context).size.width * 0.78,
                              //   height:
                              //       MediaQuery.of(context).size.height * 0.175,
                              // ),
                              SizedBox(
                                width: 60,
                                height: 60,
                                child: CircularProgressIndicator(
                                  color: red,
                                  value: loadingProgress.expectedTotalBytes !=
                                          null
                                      ? loadingProgress.cumulativeBytesLoaded /
                                          loadingProgress.expectedTotalBytes!
                                      : null,
                                ),
                              ),
                            ]),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return Image.asset('assets/imgs/logo.png',
                              width: widget.full_size
                                  ? MediaQuery.of(context).size.width
                                  : 80,
                              height: widget.full_size
                                  ? MediaQuery.of(context).size.height * 0.20
                                  : 80,
                              fit: BoxFit.contain);
                        },
                      ),
                    ),
                  ),
                  LayoutBuilder(builder:
                      (BuildContext context, BoxConstraints constraints) {
                    return Container(
                      alignment: Alignment.centerLeft,
                      width: constraints.maxWidth - 8,
                      // color: Colors.amber,
                      // height: 100,
                      decoration: const BoxDecoration(color: transparent),
                      child: Padding(
                        padding:
                            const EdgeInsetsDirectional.fromSTEB(5, 10, 0, 0),
                        child: Text(
                          widget.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: isDarkMode ? white : black,
                            fontFamily: 'Readex Pro',
                            fontSize: constraints.maxWidth * 0.08,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                  }),
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(10, 5, 10, 0),
                    child: SizedBox(
                      // color: Colors.amber,
                      child: Text(
                        widget.description,
                        style: TextStyle(
                          color: isDarkMode
                              ? Colors.white60
                              : Color.fromARGB(255, 79, 98, 106),
                          fontFamily: 'Readex Pro',
                          fontSize: MediaQuery.of(context).size.width * 0.02,
                          fontWeight: FontWeight.w400,
                          overflow: TextOverflow.ellipsis,
                        ),
                        maxLines: 4,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(10, 0, 10, 0),
                    child: SizedBox(
                      // width: constraints.maxWidth - 8,
                      // color: Colors.amber,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Rs.${widget.price}',
                            style: TextStyle(
                              color: Colors.amber,
                              fontFamily: 'Readex Pro',
                              fontSize:
                                  MediaQuery.of(context).size.width * 0.035,
                              fontWeight: FontWeight.w400,
                              overflow: TextOverflow.ellipsis,
                            ),
                            maxLines: 4,
                          ),
                          // const Spacer(),
                          CustomButton(
                            borderColor: transparent,
                            fillColor: transparent,
                            width: 25,
                            height: 0,
                            icon: Icons.add,
                            size: 22,
                            iconColor: red,
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Positioned(
                  right: 10,
                  top: 10,
                  child: GestureDetector(
                    onTap: () {
                      if (widget.favouritesList
                          .containsKey(widget.addToFavouriteID)) {
                        removeFromFavourite(widget.addToFavouriteID);
                      } else {
                        addToFavourite(widget.addToFavouriteID);
                      }
                    },
                    child: CustomButton(
                        borderColor: transparent,
                        fillColor: transparent,
                        width: 30,
                        height: 0,
                        icon: widget.favourite == true
                            ? Icons.favorite
                            : Icons.favorite_outline,
                        size: 25,
                        iconColor: red),
                  )),
            ]),
          ),
        ),
      ),
    );
  }
}

class CustomNavBar extends StatefulWidget {
  final int fav;
  final int ord;
  final int noti;
  final int cart;

  const CustomNavBar(
      {required this.fav,
      required this.ord,
      required this.noti,
      required this.cart,
      super.key});

  @override
  CustomBottomNavState createState() => CustomBottomNavState();
}

class CustomBottomNavState extends State<CustomNavBar> {
  @override
  Widget build(BuildContext context) {
    return
        // Generated code for this Bottom-NavBar Widget...
        Material(
      color: Colors.transparent,
      // elevation: 0,
      // shape: RoundedRectangleBorder(
      //   borderRadius: BorderRadius.circular(0),
      // ),
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 60,
        decoration: BoxDecoration(
          color: Color.fromARGB(97, 255, 255, 255),
          borderRadius: BorderRadius.circular(0),
          border: Border(
            top: BorderSide(
              color: Color.fromARGB(255, 224, 224, 224),
              width: 1,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              InkWell(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => MyHomePage(
                                title: '',
                              )));
                },
                child: CustomButton(
                    size: 26,
                    borderColor: transparent,
                    fillColor: transparent,
                    width: 45,
                    height: 0,
                    icon: Icons.home_outlined,
                    iconColor: Color.fromARGB(255, 79, 98, 106)),
              ),
              InkWell(
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => OrdersHistory()));
                },
                child: CustomButton(
                    size: 21,
                    borderColor: transparent,
                    fillColor: transparent,
                    width: 45,
                    height: 0,
                    icon: Icons.calendar_today_rounded,
                    iconColor: Color.fromARGB(255, 79, 98, 106)),
              ),
              InkWell(
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => Checkout()));
                },
                child: CustomButton(
                    borderColor: transparent,
                    fillColor: transparent,
                    width: 45,
                    size: 30,
                    height: 0,
                    icon: Icons.shopping_bag_outlined,
                    iconColor: Color.fromARGB(255, 79, 98, 106)),
              ),
              InkWell(
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => Favourites()));
                },
                child: CustomButton(
                    borderColor: transparent,
                    fillColor: transparent,
                    width: 45,
                    height: 0,
                    icon: Icons.favorite_border_rounded,
                    iconColor: Color.fromARGB(255, 79, 98, 106)),
              ),
              InkWell(
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => Profile()));
                },
                child: CustomButton(
                    borderColor: transparent,
                    fillColor: transparent,
                    width: 45,
                    height: 0,
                    icon: Icons.person_outline_rounded,
                    iconColor: Color.fromARGB(255, 79, 98, 106)),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class ImageSlider extends StatefulWidget {
  const ImageSlider({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _ImageSliderState createState() => _ImageSliderState();
}

class _ImageSliderState extends State<ImageSlider> {
  List imageList = [
    {"id": 1, "image_path": 'assets/images/banner1.jpg'},
    {"id": 2, "image_path": 'assets/images/banner2.jpg'},
    {"id": 3, "image_path": 'assets/images/banner3.jpg'},
    {"id": 4, "image_path": 'assets/images/banner4.jpg'}
  ];
  final CarouselSliderController carouselController =
      CarouselSliderController();
  int currentIndex = 0;

  List<String> imagePaths = [
    'assets/images/banner1.jpg',
    'assets/images/banner2.jpg',
    'assets/images/banner3.jpg',
    'assets/images/banner4.jpg',
    // Add more image paths here
  ];

  Future<void> preloadImages(BuildContext context) async {
    for (String imagePath in imagePaths) {
      final ImageProvider imageProvider = AssetImage(imagePath);
      await precacheImage(imageProvider, context);
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      preloadImages(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      color: white,
      child: Stack(
        children: [
          InkWell(
            onTap: () {
              print(currentIndex);
            },
            child: CarouselSlider(
              items: imageList
                  .map(
                    (item) => Image.asset(
                      item['image_path'],
                      fit: BoxFit.fitWidth,
                      width: double.infinity,
                    ),
                  )
                  .toList(),
              carouselController: carouselController,
              options: CarouselOptions(
                autoPlayAnimationDuration: const Duration(milliseconds: 800),
                autoPlayInterval: const Duration(seconds: 10),
                scrollPhysics: const BouncingScrollPhysics(),
                autoPlay: true,
                height: 180,
                pauseAutoPlayOnTouch: true,
                viewportFraction: 1,
                onPageChanged: (index, reason) {
                  setState(() {
                    currentIndex = index;
                  });
                },
              ),
            ),
          ),
          Positioned(
            bottom: 10,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: imageList.asMap().entries.map((entry) {
                return GestureDetector(
                  onTap: () => carouselController.animateToPage(entry.key),
                  child: Container(
                    width: currentIndex == entry.key ? 17 : 7,
                    height: 7.0,
                    margin: const EdgeInsets.symmetric(
                      horizontal: 3.0,
                    ),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: currentIndex == entry.key
                            ? red
                            : secondaryTextColor),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class CustomAddressBox extends StatefulWidget {
  final String fname;
  final String lname;
  final String address;
  final String phone;

  const CustomAddressBox({
    super.key,
    required this.fname,
    required this.lname,
    required this.address,
    required this.phone,
  });
  @override
  CustomDialogBoxState createState() => CustomDialogBoxState();
}

class CustomDialogBoxState extends State<CustomAddressBox> {
  Future<void> submitForm(String? Fname, Lname, Adress, Phone) async {
    // print('submited');
    print('$Fname  $Lname $Adress  $Phone');
    // if (Phone == '') {
    //   // Map data = ;
    databaseReferenceUser.child('info').update({
      'fname': Fname!.isNotEmpty ? Fname : widget.fname,
      'lname': Lname!.isNotEmpty ? Lname : widget.lname,
      'address': Adress!.isNotEmpty ? Adress : widget.address,
      'phone': Phone!.isNotEmpty ? Phone : widget.phone,
    }).then((_) {
      print('Data saved.');
      if (mounted) {
        infoBox(context, 'Profile Updated.');
      }
    }).catchError((error) {
      print('Failed to add item: $error');
      if (mounted) {
        infoBox(context, 'Unexpected error [0x2313]');
      }
    });
    // } else {
    // print('object');
    // await FirebaseAuth.instance.verifyPhoneNumber(
    //   phoneNumber: '+92 3047318008',
    //   verificationCompleted: (PhoneAuthCredential credential) {},
    //   verificationFailed: (FirebaseAuthException e) {
    //     print('Error msg $e');
    //   },
    //   codeSent: (String verificationId, int? resendToken) async {
    //     // Update the UI - wait for the user to enter the SMS code
    //     String smsCode = '105538';

    //     // Create a PhoneAuthCredential with the code
    //     PhoneAuthCredential credential = PhoneAuthProvider.credential(
    //         verificationId: verificationId, smsCode: smsCode);

    //     // Sign the user in (or link) with the credential
    //     await FirebaseAuth.instance.signInWithCredential(credential);
    //   },
    //   codeAutoRetrievalTimeout: (String verificationId) {},
    // );
    // }
  }

  bool validate = true;
  final _formKey = GlobalKey<FormState>();
  late String? Fname;
  late String? Lname;
  late String? Adress;
  late String? Phone;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: AlertDialog(
        backgroundColor: const Color.fromARGB(255, 17, 17, 17),
        title: Text(
          'Edit profile',
          style: TextStyle(
            color: isDarkMode ? white : black,
            fontWeight: FontWeight.w500,
          ),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.0),
        ),
        content: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 50,
                        child: TextFormField(
                          initialValue: widget.fname,
                          decoration: InputDecoration(
                            fillColor: isDarkMode
                                ? const Color.fromARGB(255, 44, 44, 44)
                                : black,
                            filled: true,
                            labelText: 'First name',
                            labelStyle: const TextStyle(color: white),
                            enabledBorder: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(color: secondaryTextColor),
                              borderRadius: BorderRadius.circular(15.0),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(color: secondaryTextColor),
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                          ),
                          style: TextStyle(
                              color: isDarkMode ? white : black, fontSize: 14),
                          onSaved: (value) {
                            // print(value);
                            Fname = value;
                            // Save logic
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 10.0),
                    Expanded(
                      child: SizedBox(
                        height: 50,
                        child: TextFormField(
                          initialValue: widget.lname,
                          decoration: InputDecoration(
                            fillColor: isDarkMode
                                ? const Color.fromARGB(255, 44, 44, 44)
                                : white,
                            filled: true,
                            labelText: 'Last name',
                            labelStyle: const TextStyle(color: white),
                            enabledBorder: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(color: secondaryTextColor),
                              borderRadius: BorderRadius.circular(15.0),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(color: secondaryTextColor),
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                          ),
                          style: const TextStyle(
                              color: Colors.white, fontSize: 14),
                          onSaved: (value) {
                            // Save logic
                            // print(value);
                            Lname = value;
                          },
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10.0),
                SizedBox(
                  child: TextFormField(
                    initialValue: widget.address,
                    decoration: InputDecoration(
                      fillColor: const Color.fromARGB(255, 44, 44, 44),
                      filled: true,
                      labelText: 'Address',
                      labelStyle: const TextStyle(color: white),
                      enabledBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: secondaryTextColor),
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: secondaryTextColor),
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                    onSaved: (value) {
                      // Save logic
                      // print(value);
                      Adress = value;
                    },
                  ),
                ),
                // const SizedBox(height: 15.0),
                Padding(
                  padding: const EdgeInsets.only(top: 15),
                  child: SizedBox(
                    height: 50,
                    child: TextFormField(
                      initialValue: widget.phone,
                      decoration: InputDecoration(
                        fillColor: const Color.fromARGB(255, 44, 44, 44),
                        filled: true,
                        labelText: 'Phone No.',
                        labelStyle: const TextStyle(color: white),
                        enabledBorder: OutlineInputBorder(
                          borderSide:
                              const BorderSide(color: secondaryTextColor),
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide:
                              const BorderSide(color: secondaryTextColor),
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                      ),
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(11),
                      ],
                      validator: (value) {
                        if (value!.isEmpty) {
                          return null;
                        } else if (value.length < 11) {
                          return 'Phone number must be 11 digits.';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        // Save logic
                        // print(value);
                        Phone = value;
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              // Perform cancel action here
              Navigator.of(context).pop();
            },
            child: const Text(
              'Cancel',
              style: TextStyle(
                color: Colors.red,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              // Perform save action here
              if (_formKey.currentState!.validate()) {
                _formKey.currentState!.save();
                Navigator.pop(context);
                submitForm(Fname, Lname, Adress, Phone);
              }
            },
            child: const Text(
              'Save',
              style: TextStyle(
                color: Colors.amber,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DefaultCard extends StatefulWidget {
  final double? width;

  const DefaultCard({
    super.key,
    this.width,
  });

  @override
  DefaultCardState createState() => DefaultCardState();
}

class DefaultCardState extends State<DefaultCard> {
  @override
  void setState(VoidCallback fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 30, right: 30, top: 10),
      child: Material(
        color: Colors.transparent,
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          width: widget.width ?? MediaQuery.of(context).size.width * 0.83,
          height: 280,
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              width: 1,
            ),
          ),
          child: Stack(children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                //img
                Padding(
                  padding: const EdgeInsets.only(top: 15),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: defaulttext,
                    ),
                    width: MediaQuery.of(context).size.width * 0.78,
                    height: MediaQuery.of(context).size.height * 0.2,
                  ),
                ),
                LayoutBuilder(builder:
                    (BuildContext context, BoxConstraints constraints) {
                  return Container(
                    //title
                    alignment: Alignment.centerLeft,
                    width: constraints.maxWidth - 8,
                    decoration: const BoxDecoration(color: fill),
                    child: Padding(
                        padding:
                            const EdgeInsetsDirectional.fromSTEB(10, 10, 0, 0),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: defaulttext,
                          ),
                          width: MediaQuery.of(context).size.width * 0.4,
                          height: MediaQuery.of(context).size.width * 0.05,
                        )),
                  );
                }),
                LayoutBuilder(builder:
                    (BuildContext context, BoxConstraints constraints) {
                  return Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(10, 10, 10, 5),
                    child: SizedBox(
                        width: constraints.maxWidth - 20,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: defaulttext,
                              ),
                              width: MediaQuery.of(context).size.width * 0.7,
                              height: MediaQuery.of(context).size.width * 0.04,
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: defaulttext,
                              ),
                              width: MediaQuery.of(context).size.width * 0.7,
                              height: MediaQuery.of(context).size.width * 0.04,
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: defaulttext,
                              ),
                              width: MediaQuery.of(context).size.width * 0.7,
                              height: MediaQuery.of(context).size.width * 0.04,
                            )
                          ],
                        )),
                  );
                }),
              ],
            ),
          ]),
        ),
      ),
    );
  }
}

class ordersCard extends StatefulWidget {
  final String status;
  final String orderId;
  final String time;
  final String name;
  final int phone;
  final String address;
  final int delivery;
  final int discount;
  final int total;
  final Map items;
  const ordersCard({
    super.key,
    required this.status,
    required this.orderId,
    required this.time,
    required this.name,
    required this.phone,
    required this.address,
    required this.delivery,
    required this.discount,
    required this.total,
    required this.items,
  });

  @override
  State<ordersCard> createState() => _ordersCardState();
}

class _ordersCardState extends State<ordersCard> {
  double cardheight = 100;
  bool card = false;
  bool expanded = false;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      overlayColor: WidgetStateColor.transparent,
      onTap: () {
        setState(() {
          cardheight = 200;
          card = card ? false : true;
          expanded = !expanded;
        });
      },
      child: Card(
        color: isDarkMode ? const Color.fromARGB(255, 53, 53, 53) : white,
        elevation: 4,
        child: AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: Container(
              width: MediaQuery.sizeOf(context).width,
              decoration: BoxDecoration(
                color: Color.fromARGB(20, 181, 157, 157),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0, 8, 0, 0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(7, 0, 0, 0),
                          child: Text(
                            'OrderID:${widget.orderId.substring(0, 9)}',
                            style: TextStyle(
                              fontFamily: 'Readex Pro',
                              color: secondaryTextColor,
                              fontSize: 10,
                              letterSpacing: 0,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(0, 0, 7, 0),
                          child: Text(
                            widget.time,
                            style: TextStyle(
                              color: isDarkMode ? white : secondaryTextColor,
                              fontFamily: 'Readex Pro',
                              fontSize: 10,
                              letterSpacing: 0,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0, 5, 0, 5),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${widget.status}',
                          style: TextStyle(
                            color: isDarkMode
                                ? white
                                : Color.fromARGB(255, 0, 29, 75),
                            fontFamily: 'Readex Pro',
                            fontSize: 16,
                            letterSpacing: 0,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Visibility(
                    visible: card,
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(0, 5, 0, 0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Padding(
                                padding:
                                    EdgeInsetsDirectional.fromSTEB(8, 0, 0, 0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Name :',
                                      style: TextStyle(
                                        color: isDarkMode
                                            ? white
                                            : secondaryTextColor,
                                        fontFamily: 'Readex Pro',
                                        fontSize: 12,
                                        letterSpacing: 0,
                                      ),
                                    ),
                                    Text(
                                      'Phone :',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: isDarkMode
                                            ? white
                                            : secondaryTextColor,
                                        fontFamily: 'Readex Pro',
                                        letterSpacing: 0,
                                      ),
                                    ),
                                    Text(
                                      'Address :',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: isDarkMode
                                            ? white
                                            : secondaryTextColor,
                                        fontFamily: 'Readex Pro',
                                        letterSpacing: 0,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Align(
                                alignment: AlignmentDirectional(0, 0),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      5, 0, 0, 0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        widget.name,
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontFamily: 'Readex Pro',
                                          color: secondaryTextColor,
                                          letterSpacing: 0,
                                        ),
                                      ),
                                      Text(
                                        '${widget.phone}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontFamily: 'Readex Pro',
                                          color: secondaryTextColor,
                                          letterSpacing: 0,
                                        ),
                                      ),
                                      SizedBox(
                                        width:
                                            (MediaQuery.sizeOf(context).width /
                                                    4) *
                                                2.7,
                                        child: Text(
                                          widget.address,
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontFamily: 'Readex Pro',
                                            color: secondaryTextColor,
                                            letterSpacing: 0,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(0, 4, 0, 0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Items',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: isDarkMode
                                      ? white
                                      : Color.fromARGB(255, 0, 29, 75),
                                  fontFamily: 'Readex Pro',
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Padding(
                                padding:
                                    EdgeInsetsDirectional.fromSTEB(0, 6, 0, 0),
                                child: ListView.builder(
                                    shrinkWrap: true,
                                    itemCount: widget.items.length,
                                    itemBuilder: (context, index) {
                                      String key =
                                          widget.items.keys.elementAt(index);
                                      Map value = widget.items[key];
                                      // print(value['size']);
                                      return Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          Text(
                                            key,
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: secondaryTextColor,
                                              fontFamily: 'Readex Pro',
                                              letterSpacing: 0,
                                            ),
                                          ),
                                          Text(
                                            value['size'].toString() == 'null'
                                                ? '   '
                                                : value['size'].toString(),
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: secondaryTextColor,
                                              fontFamily: 'Readex Pro',
                                              letterSpacing: 0,
                                            ),
                                          ),
                                          Text(
                                            value['count'].toString(),
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: secondaryTextColor,
                                              fontFamily: 'Readex Pro',
                                              letterSpacing: 0,
                                            ),
                                          ),
                                          Text(
                                            'Rs.${value['price'].toString()}',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: secondaryTextColor,
                                              fontFamily: 'Readex Pro',
                                              letterSpacing: 0,
                                            ),
                                          ),
                                        ],
                                      );
                                    })),
                          ],
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(0, 10, 0, 0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding:
                                    EdgeInsetsDirectional.fromSTEB(10, 0, 0, 0),
                                child: Text(
                                  'Delivery',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color:
                                        isDarkMode ? white : secondaryTextColor,
                                    fontFamily: 'Readex Pro',
                                    letterSpacing: 0,
                                  ),
                                ),
                              ),
                              Padding(
                                padding:
                                    EdgeInsetsDirectional.fromSTEB(0, 0, 10, 0),
                                child: Text(
                                  'Rs.${widget.delivery}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: secondaryTextColor,
                                    fontFamily: 'Readex Pro',
                                    letterSpacing: 0,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(0, 4, 0, 0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding:
                                    EdgeInsetsDirectional.fromSTEB(10, 0, 0, 0),
                                child: Text(
                                  'Discount',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color:
                                        isDarkMode ? white : secondaryTextColor,
                                    fontFamily: 'Readex Pro',
                                    letterSpacing: 0,
                                  ),
                                ),
                              ),
                              Padding(
                                padding:
                                    EdgeInsetsDirectional.fromSTEB(0, 0, 10, 0),
                                child: Text(
                                  'Rs.${widget.discount}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: secondaryTextColor,
                                    fontFamily: 'Readex Pro',
                                    letterSpacing: 0,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(0, 4, 0, 0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding:
                                    EdgeInsetsDirectional.fromSTEB(10, 0, 0, 0),
                                child: Text(
                                  'Total',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color:
                                        isDarkMode ? white : secondaryTextColor,
                                    fontFamily: 'Readex Pro',
                                    letterSpacing: 0,
                                  ),
                                ),
                              ),
                              Padding(
                                padding:
                                    EdgeInsetsDirectional.fromSTEB(0, 0, 10, 0),
                                child: Text(
                                  'Rs.${widget.total}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: secondaryTextColor,
                                    fontFamily: 'Readex Pro',
                                    letterSpacing: 0,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        !expanded
                            ? Icons.keyboard_arrow_down
                            : Icons.keyboard_arrow_up,
                        color: secondaryTextColor,
                        size: 18,
                      ),
                    ],
                  ),
                ],
              ),
            )),
      ),
    );
  }
}

class DashedLine extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: DashedLinePainter(
        dashPattern: [7, 5],
      ),
      child: Container(
        height: 1, // line height
        width: MediaQuery.of(context).size.width - 40, // line width
      ),
    );
  }
}

class DashedLinePainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final List<double> dashPattern;
  final bool isHorizontal;

  DashedLinePainter({
    this.color = secondaryTextColor,
    this.strokeWidth = 2,
    required this.dashPattern, // [dashWidth, dashSpace]
    this.isHorizontal = true,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final dashWidth = dashPattern[0];
    final dashSpace = dashPattern[1];

    if (isHorizontal) {
      for (var i = 0.0; i < size.width; i += dashWidth + dashSpace) {
        canvas.drawLine(
          Offset(i, 0),
          Offset(i + dashWidth, 0),
          paint,
        );
      }
    } else {
      for (var i = 0.0; i < size.height; i += dashWidth + dashSpace) {
        canvas.drawLine(
          Offset(0, i),
          Offset(0, i + dashWidth),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

void listenToDatabase(Function setState) {
  //get cheeze price
  databaseReferencefixed.onValue.listen((event) {
    Map data = event.snapshot.value as Map;
    setState(() {
      cheezeprice = data['cheeze']['small'];
      toppingprice = data['toppings']['small'];
      dipprice = data['dip'];
    });
  });
}

void show_item_details(BuildContext context, Map data) {
  int selectedSize = 1;
  List sizes = ['small', 'medium', 'large'];
  bool extraCheeze = false;
  bool extraToppings = false;
  bool extraDipsauce = false;
  int cheezeprice = 0;
  int toppingprice = 0;
  int dipprice = 0;
  int count = 1;
  int totalprice = data['price'][sizes[selectedSize - 1]] * count;

  Map<String, dynamic> itemData = {
    'name': '',
    'img': '',
    'tag': '',
    'totalprice': '',
    'price': '',
    'count': '',
    'size': '',
  };
  // print(data);
  void check_sizes() {
    if (data['availablesizes'].containsKey('small')) {
      selectedSize = 1;
    } else if (data['availablesizes'].containsKey('medium')) {
      selectedSize = 2;
    } else if (data['availablesizes'].containsKey('large')) {
      selectedSize = 3;
    }
  }

  check_sizes();

  Future addedSuccessfuly() {
    Navigator.pop(context);
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: Dialog(
              backgroundColor: white,
              child: Container(
                decoration: BoxDecoration(
                  color: white,
                  borderRadius: BorderRadius.circular(15),
                ),
                height: 80,
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 20),
                      child: Center(
                        child: Text('Added to Cart',
                            style: TextStyle(
                                color: black,
                                fontWeight: FontWeight.w500,
                                fontSize: 15)),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.pop(context);
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const Checkout()));
                        },
                        child: const Text('Go to Cart',
                            style: TextStyle(
                                color: red,
                                fontWeight: FontWeight.w500,
                                fontSize: 15)),
                      ),
                    ),
                  ],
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
                child: const Center(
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

  void calculatePrice(Function setState) {
    setState(() {
      cheezeprice = extraCheeze ? data['cheeze'] : 0;
      toppingprice = extraToppings ? data['topping'] : 0;
      dipprice = extraDipsauce ? data['dipsauce'] : 0;
      totalprice = (data['price'][sizes[selectedSize - 1]] * count) +
          cheezeprice +
          toppingprice +
          dipprice;
    });
    print(data);
  }

  void updateItemData(Function setState) {
    calculatePrice(setState);
    itemData['name'] = data['name'];
    itemData['img'] = data['img'];
    itemData['tag'] = data['tag'];
    itemData['totalprice'] = totalprice;
    itemData['itemprice'] = data['price'][sizes[selectedSize - 1]];
    itemData['count'] = count;
    itemData['size'] = selectedSize == 1
        ? 'Small'
        : selectedSize == 2
            ? 'Medium'
            : selectedSize == 3
                ? 'Large'
                : null;
  }

  Future? addToCart(Function setState) async {
    updateItemData(setState);
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return const Center(
            child: CircularProgressIndicator(
          color: red,
        ));
      },
    );
    await databaseReferenceCart.push().update(itemData).then((_) {
      return addedSuccessfuly();
    }).catchError((error) {
      // print('Failed to add item: $error');
      return error();
    });
  }

  void incriment(Function setState) {
    setState(() {
      count++;
    });
    updateItemData(setState);
  }

  void decriment(Function setState) {
    setState(() {
      if (count > 1) {
        count--;
      }
    });
    updateItemData(setState);
  }

  showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          // Wrap with StatefulBuilder
          builder: (BuildContext context, StateSetter setState) {
            return SizedBox(
              height: MediaQuery.of(context).size.height * 0.76,
              width: MediaQuery.of(context).size.width,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 20),
                            child: Container(
                              width: 40,
                              height: 6,
                              decoration: BoxDecoration(
                                  color: black,
                                  borderRadius: BorderRadius.circular(3)),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 15, left: 20),
                            child: Column(
                              children: [
                                Text(
                                  data['name'],
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: black,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Readex Pro',
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                top: 5, left: 20, right: 20),
                            child: Column(
                              children: [
                                Text(
                                  data['decsription'],
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: secondaryTextColor,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: 'Readex Pro',
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                right: 20, left: 20, top: 20),
                            child: Container(
                              alignment: Alignment.center,
                              width: MediaQuery.of(context).size.width - 40,
                              // height: 350,
                              decoration: BoxDecoration(
                                color: Color.fromARGB(255, 233, 233, 233),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  data['hassize'] == true
                                      ? Column(children: [
                                          Padding(
                                            padding: EdgeInsets.only(
                                                top: 10, left: 20, bottom: 10),
                                            child: Text(
                                              'Variation',
                                              style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                          ),
                                          DashedLine(),
                                          Padding(
                                            padding: EdgeInsets.only(
                                                top: 10, left: 0),
                                            child: data['availablesizes']
                                                        ['small'] !=
                                                    null
                                                ? Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(left: 20),
                                                        child: Text(
                                                          'Small',
                                                          style: TextStyle(
                                                              color: Color
                                                                  .fromARGB(
                                                                      255,
                                                                      60,
                                                                      76,
                                                                      81),
                                                              fontSize: 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500),
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                right: 10),
                                                        child: Row(
                                                          children: [
                                                            Text(
                                                              'Rs. ${data['availablesizes']['small'] != null ? data['price']['small'] : '0'}',
                                                              style: TextStyle(
                                                                  color: Color
                                                                      .fromARGB(
                                                                          255,
                                                                          60,
                                                                          76,
                                                                          81),
                                                                  fontSize: 14,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500),
                                                            ),
                                                            SizedBox(
                                                              width: 10,
                                                            ),
                                                            SizedBox(
                                                              width: 20,
                                                              height: 25,
                                                              child: Radio(
                                                                  activeColor:
                                                                      Colors
                                                                          .amber,
                                                                  value: 1,
                                                                  toggleable:
                                                                      true,
                                                                  groupValue:
                                                                      selectedSize,
                                                                  onChanged:
                                                                      (size) {
                                                                    setState(
                                                                        () {
                                                                      selectedSize =
                                                                          size!;
                                                                      updateItemData(
                                                                          setState);
                                                                    });
                                                                  }),
                                                            ),
                                                          ],
                                                        ),
                                                      )
                                                    ],
                                                  )
                                                : Container(),
                                          ),
                                          data['availablesizes']['medium'] !=
                                                  null
                                              ? Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              left: 20),
                                                      child: Text(
                                                        'Medium',
                                                        style: TextStyle(
                                                            color:
                                                                Color.fromARGB(
                                                                    255,
                                                                    60,
                                                                    76,
                                                                    81),
                                                            fontSize: 14,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              right: 10),
                                                      child: Row(
                                                        children: [
                                                          Text(
                                                            'Rs. ${data['availablesizes']['medium'] != null ? data['price']['medium'] : '0'}',
                                                            style: TextStyle(
                                                                color: Color
                                                                    .fromARGB(
                                                                        255,
                                                                        60,
                                                                        76,
                                                                        81),
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500),
                                                          ),
                                                          SizedBox(
                                                            width: 10,
                                                          ),
                                                          SizedBox(
                                                            width: 20,
                                                            height: 25,
                                                            child: Radio(
                                                                activeColor:
                                                                    Colors
                                                                        .amber,
                                                                value: 2,
                                                                groupValue:
                                                                    selectedSize,
                                                                onChanged:
                                                                    (size) {
                                                                  setState(() {
                                                                    selectedSize =
                                                                        size!;
                                                                    updateItemData(
                                                                        setState);
                                                                  });
                                                                }),
                                                          ),
                                                        ],
                                                      ),
                                                    )
                                                  ],
                                                )
                                              : Container(),
                                          data['availablesizes']['large'] !=
                                                  null
                                              ? Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              left: 20),
                                                      child: Text(
                                                        'large',
                                                        style: TextStyle(
                                                            color:
                                                                Color.fromARGB(
                                                                    255,
                                                                    60,
                                                                    76,
                                                                    81),
                                                            fontSize: 14,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              right: 10),
                                                      child: Row(
                                                        children: [
                                                          Text(
                                                            'Rs. ${data['availablesizes']['large'] != null ? data['price']['large'] : '0'}',
                                                            style: TextStyle(
                                                                color: Color
                                                                    .fromARGB(
                                                                        255,
                                                                        60,
                                                                        76,
                                                                        81),
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500),
                                                          ),
                                                          SizedBox(
                                                            width: 10,
                                                          ),
                                                          SizedBox(
                                                            width: 20,
                                                            height: 25,
                                                            child: Radio(
                                                                activeColor:
                                                                    Colors
                                                                        .amber,
                                                                value: 3,
                                                                groupValue:
                                                                    selectedSize,
                                                                onChanged:
                                                                    (size) {
                                                                  setState(() {
                                                                    selectedSize =
                                                                        size!;
                                                                    updateItemData(
                                                                        setState);
                                                                  });
                                                                }),
                                                          ),
                                                        ],
                                                      ),
                                                    )
                                                  ],
                                                )
                                              : Container(),
                                        ])
                                      : Container(),
                                  Padding(
                                    padding: EdgeInsets.only(
                                        top: 20, left: 0, bottom: 10),
                                    child: data['tag'] != 'icecream'
                                        ? Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                                Text(
                                                  'Extra add-on',
                                                  style: TextStyle(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w500),
                                                )
                                              ])
                                        : Container(),
                                  ),
                                  data['tag'] != 'icecream'
                                      ? DashedLine()
                                      : Container(),
                                  SizedBox(height: 4),
                                  data['tag'] == 'pizza' ||
                                          data['tag'] == 'burger'
                                      ? Padding(
                                          padding:
                                              EdgeInsets.only(top: 10, left: 0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 20),
                                                child: Text(
                                                  'Cheeze',
                                                  style: TextStyle(
                                                      color: Color.fromARGB(
                                                          255, 60, 76, 81),
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w500),
                                                ),
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    right: 10),
                                                child: Row(
                                                  children: [
                                                    Text(
                                                      'Rs.${data['cheeze']}',
                                                      style: TextStyle(
                                                          color: Color.fromARGB(
                                                              255, 60, 76, 81),
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                    SizedBox(
                                                      width: 10,
                                                    ),
                                                    SizedBox(
                                                      width: 20,
                                                      height: 25,
                                                      child: Checkbox(
                                                          activeColor:
                                                              Colors.amber,
                                                          value: extraCheeze,
                                                          onChanged: (value) {
                                                            setState(() {
                                                              extraCheeze =
                                                                  value!;
                                                              updateItemData(
                                                                setState,
                                                              );
                                                            });
                                                          }),
                                                    ),
                                                  ],
                                                ),
                                              )
                                            ],
                                          ),
                                        )
                                      : Container(),
                                  data['tag'] == 'pizza'
                                      ? Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 20),
                                              child: Text(
                                                'Toppings',
                                                style: TextStyle(
                                                    color: Color.fromARGB(
                                                        255, 60, 76, 81),
                                                    fontSize: 14,
                                                    fontWeight:
                                                        FontWeight.w500),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  right: 10),
                                              child: Row(
                                                children: [
                                                  Text(
                                                    'Rs.${data['topping']}',
                                                    style: TextStyle(
                                                        color: Color.fromARGB(
                                                            255, 60, 76, 81),
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                  SizedBox(
                                                    width: 10,
                                                  ),
                                                  SizedBox(
                                                    width: 20,
                                                    height: 25,
                                                    child: Checkbox(
                                                        activeColor:
                                                            Colors.amber,
                                                        value: extraToppings,
                                                        onChanged: (value) {
                                                          setState(() {
                                                            extraToppings =
                                                                value!;
                                                            updateItemData(
                                                              setState,
                                                            );
                                                          });
                                                        }),
                                                  ),
                                                ],
                                              ),
                                            )
                                          ],
                                        )
                                      : Container(),
                                  data['tag'] != 'icecream'
                                      ? Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 20),
                                              child: Text(
                                                'Dipsauce',
                                                style: TextStyle(
                                                    color: Color.fromARGB(
                                                        255, 60, 76, 81),
                                                    fontSize: 14,
                                                    fontWeight:
                                                        FontWeight.w500),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  right: 10),
                                              child: Row(
                                                children: [
                                                  Text(
                                                    'Rs.${data['dipsauce']}',
                                                    style: TextStyle(
                                                        color: Color.fromARGB(
                                                            255, 60, 76, 81),
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                  SizedBox(
                                                    width: 10,
                                                  ),
                                                  SizedBox(
                                                    width: 20,
                                                    height: 25,
                                                    child: Checkbox(
                                                        activeColor:
                                                            Colors.amber,
                                                        value: extraDipsauce,
                                                        onChanged: (value) {
                                                          setState(() {
                                                            extraDipsauce =
                                                                value!;
                                                            updateItemData(
                                                                setState);
                                                          });
                                                        }),
                                                  ),
                                                ],
                                              ),
                                            )
                                          ],
                                        )
                                      : Container(),
                                  SizedBox(
                                    height: 10,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 20, top: 20, bottom: 5, right: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width * 0.3,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.amber,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              InkWell(
                                onTap: () => decriment(setState),
                                child: Container(
                                  width: 25,
                                  height: 25,
                                  decoration: BoxDecoration(
                                    color: white,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Center(child: Icon(Icons.remove)),
                                ),
                              ),
                              Text(
                                count.toString(),
                                style: TextStyle(
                                    color: black, fontWeight: FontWeight.w500),
                              ),
                              InkWell(
                                onTap: () => incriment(setState),
                                child: Container(
                                  width: 25,
                                  height: 25,
                                  decoration: BoxDecoration(
                                    color: white,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Center(child: Icon(Icons.add)),
                                ),
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            addToCart(setState);
                          },
                          child: Container(
                              width: MediaQuery.of(context).size.width * 0.55,
                              height: 50,
                              decoration: BoxDecoration(
                                color: Color.fromARGB(255, 29, 46, 47),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Center(
                                  child: Text(
                                'Add to cart (Rs.$totalprice)',
                                style: TextStyle(color: white, fontSize: 13),
                              ))),
                        )
                      ],
                    ),
                  )
                ],
              ),
            );
          },
        );
      });
}

// 192.168.137.24
