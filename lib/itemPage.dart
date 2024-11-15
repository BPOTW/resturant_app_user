import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'check_out.dart';
import 'custom_widgets.dart';
import 'colors.dart';
import 'references.dart';

class itempage extends StatefulWidget {
  final String title;
  final String tag;
  final bool hasSize;
  final String description;
  final Map Itemprice;
  final String img;
  final List Cheezeprice;
  final List sideorderList;
  final List Toppingsprice;
  final String ID;
  final int itemLimit;
  final Map availableSizes;
  final bool side;
  const itempage(
      {super.key,
      required this.availableSizes,
      required this.hasSize,
      required this.itemLimit,
      required this.sideorderList,
      required this.tag,
      required this.img,
      required this.ID,
      required this.title,
      required this.description,
      required this.Itemprice,
      required this.Cheezeprice,
      required this.Toppingsprice,
      required this.side});

  @override
  _itempageState createState() => _itempageState();
}

// final DatabaseReference databaseReferencefixed =
//     FirebaseDatabase.instance.ref().child('fixed');

// final DatabaseReference databaseReferenceItems =
//     FirebaseDatabase.instance.ref().child('items');

// final DatabaseReference databaseReferenceCart =
//     FirebaseDatabase.instance.ref().child('users/03006884579/cart');

class _itempageState extends State<itempage>
    with SingleTickerProviderStateMixin {
  double AnimatedimageSize = 200;

  final ScrollController _scrollController = ScrollController();
  // final double _scrollToPosition = 300.0;
  bool _additionalMenu = false;
  Map selectedOption = {'': ''};
  int Price = 0;
  int dipsaucePrice = 0;
  Map cheezePrice = {'small': 0, 'medium': 0, 'large': 0};
  Map toppingsPrice = {'small': 0, 'medium': 0, 'large': 0};
  Map<String, dynamic> itemsAdded = {};
  Map itemsData = {};
  Map isItemAdded = {};
  String selectedCheeze = '0';
  String selectedToppings = '0';
  String mainItemSize = '0';
  Color smallCheezeColor = fill;
  Color mediumCheezeColor = fill;
  Color largeCheezeColor = fill;
  Color smallToppingsColor = fill;
  Color mediumToppingsColor = fill;
  Color largeToppingsColor = fill;

  @override
  void setState(VoidCallback fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  @override
  void initState() {
    super.initState();
    // print(widget.Itemprice);
    listenToDatabase();

    setState(() {
      itemsData[widget.ID] = {
        'name': widget.title,
        'img': widget.img,
        'count': 1,
        'size': 'small',
        'cheeze': '0',
        'toppings': '0',
        'itemprice': 0,
        'totalprice': 0,
      };
    });

    if (widget.hasSize) {
      _changeContainerColor(widget.availableSizes.containsKey('small')
          ? 'small'
          : widget.availableSizes.containsKey('medium')
              ? 'medium'
              : widget.availableSizes.containsKey('large')
                  ? 'large'
                  : widget.availableSizes.containsKey('xl')
                      ? 'xl'
                      : 'small');
      setState(() {
        itemsData[widget.ID] = {
          'name': widget.title,
          'img': widget.img,
          'count': 1,
          'size': mainItemSize,
          'cheeze': '0',
          'toppings': '0',
          'itemprice': widget.Itemprice[mainItemSize],
          'totalprice':
              (widget.Itemprice[mainItemSize] * itemsData[widget.ID]['count']),
        };
      });
    } else {
      _changeContainerColor('small');
      imageAnimationSize(240);
    }
    // print(mainItemSize);
  }

  void listenToDatabase() {
    //get cheeze price
    databaseReferencefixed.child('cheeze').onValue.listen((event) {
      Map data = event.snapshot.value as Map;
      setState(() {
        cheezePrice = {
          'small': data['small'],
          'medium': data['medium'],
          'large': data['large']
        };
      });
    });
    //get toppings price
    databaseReferencefixed.child('toppings').onValue.listen((event) {
      Map data = event.snapshot.value as Map;
      setState(() {
        toppingsPrice = {
          'small': data['small'],
          'medium': data['medium'],
          'large': data['large']
        };
      });
    });
  }

  void add() {
    if (itemsData[widget.ID]['count'] > 0 &&
        itemsData[widget.ID]['count'] < 20) {
      setState(() {
        updateList(widget.ID, 'count', itemsData[widget.ID]['count'] += 1);
      });
      updatePrice();
      calculatePrice();
    }
  }

  void remove() {
    if (itemsData[widget.ID]['count'] > 1 &&
        itemsData[widget.ID]['count'] < 21) {
      setState(() {
        updateList(widget.ID, 'count', itemsData[widget.ID]['count'] -= 1);
      });
      updatePrice();
      calculatePrice();
    }
  }

  void scrollToPosition() {
    // _scrollController.animateTo(
    //   100,
    //   duration: const Duration(milliseconds: 200),
    //   curve: Curves.easeInOut,
    // );
  }

  void _changeContainerColor(String size) {
    setState(() {
      mainItemSize = size;
      smallSizeColor = size == 'small' ? red : fill;
      mediumSizeColor = size == 'medium' ? red : fill;
      largeSizeColor = size == 'large' ? red : fill;
      xlSizeColor = size == 'xl' ? red : fill;
    });
    updateList(widget.ID, 'size', mainItemSize);
    updatePrice();
    calculatePrice();
  }

  void _changeContainerColorCheeze(String containerIndex) {
    // print(containerIndex);
    setState(() {
      selectedCheeze = containerIndex;
      smallCheezeColor = containerIndex == 'small' ? red : fill;
      mediumCheezeColor = containerIndex == 'medium' ? red : fill;
      largeCheezeColor = containerIndex == 'large' ? red : fill;

      itemsData[widget.ID] = {
        'name': widget.title,
        'img': widget.img,
        'count': itemsData[widget.ID]['count'],
        'size': mainItemSize,
        'cheeze': selectedCheeze,
        'toppings': selectedToppings,
        'itemprice': widget.Itemprice[mainItemSize],
        'totalprice': itemsData[widget.ID]['totalprice'],
      };
    });
    listenToDatabase();
    updateList(widget.ID, 'cheeze', selectedCheeze);
    updatePrice();
    calculatePrice();
  }

  void _changeContainerColorToppings(String containerIndex) {
    // print(containerIndex);
    setState(() {
      selectedToppings = containerIndex;
      smallToppingsColor = containerIndex == 'small' ? red : fill;
      mediumToppingsColor = containerIndex == 'medium' ? red : fill;
      largeToppingsColor = containerIndex == 'large' ? red : fill;

      itemsData[widget.ID] = {
        'name': widget.title,
        'img': widget.img,
        'count': itemsData[widget.ID]['count'],
        'size': mainItemSize,
        'cheeze': selectedCheeze,
        'toppings': selectedToppings,
        'itemprice': widget.Itemprice[mainItemSize],
        'totalprice': itemsData[widget.ID]['totalprice'],
      };
    });
    listenToDatabase();
    updateList(widget.ID, 'toppings', selectedToppings);
    updatePrice();
    calculatePrice();
  }

  Future? addToCart() async {
    calculatePrice();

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
    await databaseReferenceCart.update(itemsAdded).then((_) {
      return addedSuccessfuly();
    }).catchError((error) {
      // print('Failed to add item: $error');
      return error();
    });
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
                height: 80,
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 20),
                      child: Center(
                        child: Text('Added to Cart',
                            style: TextStyle(
                                color: white,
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

  void addToList(String key, name, img, count, size, cheeze, toppings,
      totalPrice, itemPrice, tag) {
    setState(() {
      isItemAdded[key] = true;
      itemsAdded[key] = {
        'name': name,
        'img': img,
        'count': count,
        'size': size,
        'cheeze': cheeze,
        'toppings': toppings,
        'totalprice': totalPrice,
        'itemprice': itemPrice,
        'tag': tag,
      };
    });
    calculatePrice();
  }

  void updateList(var key, item, value) {
    print('The data key is $key, item is $item, and value is $value');
    setState(() {
      itemsData[key][item] = value;
    });
  }

  void removeFromList(String key) {
    setState(() {
      itemsAdded.remove(key);
      isItemAdded.remove(key);
    });
    calculatePrice();
  }

  void updatePrice() {
    updateList(widget.ID, 'itemprice', widget.Itemprice[mainItemSize]);

    int CPrice = cheezePrice[itemsData[widget.ID]['toppings']] ?? 0;
    int TPrice = cheezePrice[itemsData[widget.ID]['cheeze']] ?? 0;

    updateList(
        widget.ID,
        'totalprice',
        (itemsData[widget.ID]['itemprice'] * itemsData[widget.ID]['count']) +
            CPrice +
            TPrice);

    addToList(
        widget.ID,
        itemsData[widget.ID]['name'],
        itemsData[widget.ID]['img'],
        itemsData[widget.ID]['count'],
        itemsData[widget.ID]['size'],
        itemsData[widget.ID]['cheeze'],
        itemsData[widget.ID]['toppings'],
        itemsData[widget.ID]['totalprice'],
        itemsData[widget.ID]['itemprice'],
        widget.tag);
  }

  void calculatePrice() {
    Price = 0;
    itemsAdded.forEach((key, value) {
      setState(() {
        Price += value['totalprice'] as int;
      });
    });
  }

  void imageAnimationSize(double size) {
    setState(() {
      AnimatedimageSize = size;
      if (_additionalMenu) {
        scrollToPosition();
      }
    });
  }

  Set<int> selectedContainerIndices = <int>{};
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        extendBody: true,
        backgroundColor: isDarkMode
            ? const Color.fromARGB(255, 12, 12, 12)
            : background_white,
        body: SizedBox(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              SingleChildScrollView(
                controller: _scrollController,
                child: Column(children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height * 0.44,
                    child: Stack(
                      children: [
                        // Container(
                        //   width: double.infinity,
                        //   height: 250,
                        //   decoration: BoxDecoration(
                        //       // color: fill,
                        //       gradient: const LinearGradient(
                        //         begin: Alignment.topCenter,
                        //         end: Alignment.bottomCenter,
                        //         colors: [
                        //           red, // Dark Red
                        //           Color.fromARGB(
                        //               255, 213, 37, 46), // Darker Red
                        //           Color.fromARGB(
                        //               255, 239, 56, 66), // Even Darker Red
                        //         ],
                        //       ),
                        //       borderRadius: BorderRadius.only(
                        //           bottomLeft: Radius.circular(
                        //               MediaQuery.of(context).size.width * 0.40),
                        //           bottomRight: Radius.circular(
                        //               MediaQuery.of(context).size.width *
                        //                   0.40))),
                        // ),
                        // Image.asset(
                        //   'assets/imgs/melted_cheeze.png',
                        //   width: MediaQuery.of(context).size.width,
                        //   fit: BoxFit.cover,
                        //   isAntiAlias: true,
                        //   filterQuality: FilterQuality.high,
                        // ),
                        Positioned(
                          top: 40,
                          right: 0,
                          left: 0,
                          child: AnimatedSize(
                            duration: const Duration(milliseconds: 1000),
                            curve: Curves.easeInOut,
                            onEnd: () {
                              scrollToPosition();
                            },
                            child: Image.network(
                              'https://firebasestorage.googleapis.com/v0/b/fir-b18fc.appspot.com/o/${widget.img}.png?alt=media',
                              // 'assets/images/${widget.img}.png',
                              height: AnimatedimageSize,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return Image.asset(
                                    'assets/images/replacement.png',
                                    width: MediaQuery.of(context).size.width,
                                    height: MediaQuery.of(context).size.height *
                                        0.20,
                                    fit: BoxFit.contain);
                              },
                            ),
                          ),
                        ),
                        Positioned(
                            top: 15,
                            left: 15,
                            child: InkWell(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: const Icon(
                                Icons.arrow_back_ios_new_rounded,
                                color: black,
                              ),
                            )),
                      ],
                    ),
                  ),
                  //count
                  Container(
                    width: 140,
                    height: 50,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: isDarkMode
                            ? fill
                            : const Color.fromARGB(255, 234, 230, 230)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        GestureDetector(
                          onTap: () {
                            remove();
                          },
                          child: const CustomButton(
                              borderColor: border,
                              fillColor: Colors.amber,
                              width: 35,
                              height: 0,
                              icon: Icons.remove_rounded,
                              iconColor: black),
                        ),
                        Text(
                          itemsData.containsKey(widget.ID)
                              ? '${itemsData[widget.ID]['count']}'
                              : '0',
                          style: const TextStyle(fontSize: 17, color: black),
                        ),
                        GestureDetector(
                          onTap: () {
                            add();
                          },
                          child: const CustomButton(
                              borderColor: border,
                              fillColor: Colors.amber,
                              width: 35,
                              height: 0,
                              icon: Icons.add_rounded,
                              iconColor: black),
                        )
                      ],
                    ),
                  ),
                  //title
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.90,
                      child: Text(
                        widget.title,
                        style: const TextStyle(
                            fontFamily: 'Readex Pro',
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: Colors.white),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  ),
                  //description
                  Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(20, 10, 10, 0),
                    child: Text(
                      widget.description,
                      style: const TextStyle(
                        fontFamily: 'Readex Pro',
                        color: Color.fromARGB(255, 136, 148, 158),
                        fontSize: 13,
                      ),
                    ),
                  ),
                  //sizes
                  Visibility(
                    visible: widget.hasSize,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        height: 50,
                        decoration: const BoxDecoration(
                          color: Color(0x4C131212),
                        ),
                        alignment: const AlignmentDirectional(-1, 0),
                        child: Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                              20, 0, 10, 0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsetsDirectional.fromSTEB(
                                    0, 0, 15, 0),
                                child: Text(
                                  widget.tag == 'icecream' ? 'Scoops' : 'Size',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                      fontFamily: 'Readex Pro',
                                      fontSize: 19,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white),
                                ),
                              ),
                              Visibility(
                                visible: widget.availableSizes
                                        .containsKey('small') &&
                                    widget.availableSizes['small'] != 'null',
                                child: GestureDetector(
                                  onTap: () {
                                    // imageAnimationSize(190);
                                    _changeContainerColor('small');
                                    setState(() {
                                      _additionalMenu = true;
                                      // mainItemSize = 'samll';
                                      // if (_additionalMenu) {
                                      //   scrollToPosition();
                                      // }
                                    });
                                  },
                                  child: Align(
                                    alignment: const AlignmentDirectional(0, 0),
                                    child: Padding(
                                      padding:
                                          const EdgeInsetsDirectional.fromSTEB(
                                              0, 0, 10, 0),
                                      child: Container(
                                        width: 40,
                                        height: 40,
                                        decoration: BoxDecoration(
                                          color: smallSizeColor,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Align(
                                          alignment:
                                              const AlignmentDirectional(0, 0),
                                          child: Text(
                                            '${widget.availableSizes['small']}',
                                            style: const TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.w500),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Visibility(
                                visible: widget.availableSizes
                                        .containsKey('medium') &&
                                    widget.availableSizes['medium'] != 'null',
                                child: GestureDetector(
                                  onTap: () {
                                    _changeContainerColor('medium');
                                    // imageAnimationSize(215);
                                    setState(() {
                                      // mainItemSize = 'medium';
                                      _additionalMenu = true;
                                      // if (_additionalMenu) {
                                      //   scrollToPosition();
                                      // }
                                    });
                                  },
                                  child: Align(
                                    alignment: const AlignmentDirectional(0, 0),
                                    child: Padding(
                                      padding:
                                          const EdgeInsetsDirectional.fromSTEB(
                                              0, 0, 10, 0),
                                      child: Container(
                                        width: 40,
                                        height: 40,
                                        decoration: BoxDecoration(
                                          color: mediumSizeColor,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Align(
                                          alignment:
                                              const AlignmentDirectional(0, 0),
                                          child: Text(
                                            '${widget.availableSizes['medium']}',
                                            style: const TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.w500),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Visibility(
                                visible: widget.availableSizes
                                        .containsKey('large') &&
                                    widget.availableSizes['large'] != 'null',
                                child: GestureDetector(
                                  onTap: () {
                                    _changeContainerColor('large');
                                    // imageAnimationSize(240);
                                    setState(() {
                                      _additionalMenu = true;
                                      // mainItemSize = 'large';
                                      // if (_additionalMenu) {
                                      //   scrollToPosition();
                                      // }
                                    });
                                  },
                                  child: Align(
                                    alignment: const AlignmentDirectional(0, 0),
                                    child: Padding(
                                      padding:
                                          const EdgeInsetsDirectional.fromSTEB(
                                              0, 0, 10, 0),
                                      child: Container(
                                        width: 40,
                                        height: 40,
                                        decoration: BoxDecoration(
                                          color: largeSizeColor,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Align(
                                          alignment:
                                              const AlignmentDirectional(0, 0),
                                          child: Text(
                                            '${widget.availableSizes['large']}',
                                            style: const TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.w500),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Visibility(
                                visible:
                                    widget.availableSizes.containsKey('xl') &&
                                        widget.availableSizes['xl'] != 'null',
                                child: GestureDetector(
                                  onTap: () {
                                    _changeContainerColor('xl');
                                    // imageAnimationSize(265);
                                    setState(() {
                                      _additionalMenu = true;
                                      mainItemSize = 'xl';
                                      // if (_additionalMenu) {
                                      //   scrollToPosition();
                                      // }
                                    });
                                  },
                                  child: Align(
                                    alignment: const AlignmentDirectional(0, 0),
                                    child: Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: xlSizeColor,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Align(
                                        alignment:
                                            const AlignmentDirectional(0, 0),
                                        child: Text(
                                          '${widget.availableSizes['xl']}',
                                          style: const TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w500),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  //additional
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Visibility(
                        visible: widget.tag == 'pizza',
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 30),
                              child: Container(
                                width: MediaQuery.of(context).size.width,
                                height: 40,
                                color: fill,
                                child: const Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          15, 0, 0, 0),
                                      child: Text(
                                        'Additional',
                                        style: TextStyle(
                                            fontFamily: 'Readex Pro',
                                            fontSize: 17,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 20),
                              child: SizedBox(
                                width: MediaQuery.of(context).size.width,
                                height: 50,
                                child: Row(
                                  children: [
                                    const Padding(
                                      padding:
                                          EdgeInsets.only(left: 20, right: 13),
                                      child: Text(
                                        'Cheeze',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: GestureDetector(
                                        onTap: () {
                                          _changeContainerColorCheeze(
                                              selectedCheeze == 'small'
                                                  ? '0'
                                                  : 'small');
                                        },
                                        child: Container(
                                          alignment: Alignment.center,
                                          width: 60,
                                          height: 60,
                                          decoration: BoxDecoration(
                                              color: smallCheezeColor,
                                              borderRadius:
                                                  BorderRadius.circular(20)),
                                          child: const Text(
                                            'Small',
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 10),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: GestureDetector(
                                        onTap: () {
                                          _changeContainerColorCheeze(
                                              selectedCheeze == 'medium'
                                                  ? '0'
                                                  : 'medium');
                                        },
                                        child: Container(
                                          alignment: Alignment.center,
                                          width: 60,
                                          height: 60,
                                          decoration: BoxDecoration(
                                              color: mediumCheezeColor,
                                              borderRadius:
                                                  BorderRadius.circular(20)),
                                          child: const Text(
                                            'Medium',
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 10),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: GestureDetector(
                                        onTap: () {
                                          _changeContainerColorCheeze(
                                              selectedCheeze == 'large'
                                                  ? '0'
                                                  : 'large');
                                        },
                                        child: Container(
                                          alignment: Alignment.center,
                                          width: 60,
                                          height: 60,
                                          decoration: BoxDecoration(
                                              color: largeCheezeColor,
                                              borderRadius:
                                                  BorderRadius.circular(20)),
                                          child: const Text(
                                            'Large',
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 10),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 20),
                              child: SizedBox(
                                width: MediaQuery.of(context).size.width,
                                height: 50,
                                child: Row(
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.only(left: 20),
                                      child: Text(
                                        'Toppings ',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: GestureDetector(
                                        onTap: () {
                                          _changeContainerColorToppings(
                                              selectedToppings == 'small'
                                                  ? '0'
                                                  : 'small');
                                        },
                                        child: Container(
                                          alignment: Alignment.center,
                                          width: 60,
                                          height: 60,
                                          decoration: BoxDecoration(
                                              color: smallToppingsColor,
                                              borderRadius:
                                                  BorderRadius.circular(20)),
                                          child: const Text(
                                            'Small',
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 10),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: GestureDetector(
                                        onTap: () {
                                          _changeContainerColorToppings(
                                              selectedToppings == 'medium'
                                                  ? '0'
                                                  : 'medium');
                                        },
                                        child: Container(
                                          alignment: Alignment.center,
                                          width: 60,
                                          height: 60,
                                          decoration: BoxDecoration(
                                              color: mediumToppingsColor,
                                              borderRadius:
                                                  BorderRadius.circular(20)),
                                          child: const Text(
                                            'Medium',
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 10),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: GestureDetector(
                                        onTap: () {
                                          _changeContainerColorToppings(
                                              selectedToppings == 'large'
                                                  ? '0'
                                                  : 'large');
                                        },
                                        child: Container(
                                          alignment: Alignment.center,
                                          width: 60,
                                          height: 60,
                                          decoration: BoxDecoration(
                                              color: largeToppingsColor,
                                              borderRadius:
                                                  BorderRadius.circular(20)),
                                          child: const Text(
                                            'Large',
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 10),
                                          ),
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
                      //Additional side order items
                      Visibility(
                        visible: widget.side ? true : false,
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 20),
                              child: Container(
                                alignment: Alignment.centerLeft,
                                width: MediaQuery.of(context).size.width,
                                height: 40,
                                color: fill,
                                child: const Padding(
                                  padding: EdgeInsets.only(left: 20),
                                  child: Text('Side orders',
                                      style: TextStyle(
                                          fontFamily: 'Readex Pro',
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white)),
                                ),
                              ),
                            ),
                            FirebaseAnimatedList(
                              reverse: false,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              scrollDirection: Axis.vertical,
                              query: databaseReferenceItems,
                              itemBuilder: (BuildContext context,
                                  DataSnapshot snapshot,
                                  Animation<double> animation,
                                  index) {
                                Map data = snapshot.value as Map;
                                String key = snapshot.key ?? 'Null';
                                String name = data['name'];
                                String img = data['img'];
                                String tag = data['tag'];
                                // bool side = data['side'];
                                bool hassize = data['hassize'];
                                Map sizes = data['availablesizes'];
                                Map itemPrice = data['price'];
                                int itemLimit = data['limit'];
                                // print(index);

                                bool isSelected =
                                    selectedContainerIndices.contains(index);

                                if (widget.sideorderList.contains(tag) &&
                                    widget.title != name) {
                                  // print(sizes);
                                  if (!selectedOption.containsKey(key)) {
                                    selectedOption[key] =
                                        sizes.keys.elementAt(0);
                                  }

                                  if (!itemsData.containsKey(key)) {
                                    itemsData[key] = {
                                      'count': 0,
                                      'size': 'small',
                                      'cheeze': null,
                                      'toppings': null,
                                      'itemprice': 0,
                                      'totalprice': 0,
                                    };
                                  }
                                  // print(itemPrice['xl']);
                                  // if (side) {
                                  itemsData[key]['itemprice'] =
                                      itemPrice[selectedOption[key]];
                                  // } else {
                                  //   itemsData[key]['itemprice'] =
                                  //       itemPrice['small'];
                                  // }
                                  // print('First key is $key');

                                  // print('Price ${itemsData[key]}');
                                  // print(
                                  //     'Name ${name} Option ${selectedOption[key]} Price ${itemsData[key]['itemprice']} Price2 ${itemPrice[selectedOption[key]]}');
                                  // print(selectedOption);
                                  return Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                        10, 10, 10, 0),
                                    child: Container(
                                      width:
                                          MediaQuery.of(context).size.width * 1,
                                      height: 135,
                                      decoration: BoxDecoration(
                                          color: fill,
                                          borderRadius:
                                              BorderRadius.circular(20)),
                                      child: Row(
                                        children: [
                                          //image
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(left: 10),
                                            child: Image.network(
                                              'https://firebasestorage.googleapis.com/v0/b/fir-b18fc.appspot.com/o/$img.png?alt=media',
                                              height: 80,
                                              width: 80,
                                              fit: BoxFit.contain,
                                              errorBuilder:
                                                  (context, error, stackTrace) {
                                                return Image.asset(
                                                    'assets/images/replacement.png',
                                                    width:
                                                        MediaQuery.of(context)
                                                            .size
                                                            .width,
                                                    height:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.20,
                                                    fit: BoxFit.contain);
                                              },
                                            ),
                                          ),
                                          //rest of the content
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              //title
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 10, left: 15),
                                                child: Text(name,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                        fontFamily:
                                                            'Readex Pro',
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: Colors.white)),
                                              ),
                                              //price
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 5, left: 15),
                                                child: Text(
                                                    'PKR.${itemsData[key]['itemprice']}',
                                                    style: const TextStyle(
                                                        fontFamily:
                                                            'Readex Pro',
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color:
                                                            secondaryTextColor)),
                                              ),
                                              //item count and dropdown
                                              Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          top: 7, left: 2),
                                                  child: SizedBox(
                                                    width:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .width *
                                                            0.65,
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      children: [
                                                        Expanded(
                                                          child: Row(
                                                            children: [
                                                              //item - button
                                                              GestureDetector(
                                                                onTap: () {
                                                                  if (itemsData[
                                                                              key]
                                                                          [
                                                                          'count'] ==
                                                                      1) {
                                                                    updateList(
                                                                        key,
                                                                        'count',
                                                                        0);
                                                                    removeFromList(
                                                                        key);
                                                                    selectedContainerIndices
                                                                        .remove(
                                                                            index);
                                                                  } else {
                                                                    updateList(
                                                                        key,
                                                                        'count',
                                                                        itemsData[key]['count'] > 0
                                                                            ? itemsData[key]['count'] -
                                                                                1
                                                                            : itemsData[key]['count']);

                                                                    updateList(
                                                                        key,
                                                                        'totalprice',
                                                                        itemsData[key]['itemprice'] *
                                                                            itemsData[key]['count']);
                                                                    if (isItemAdded[key] !=
                                                                            null &&
                                                                        isItemAdded[
                                                                            key]) {
                                                                      addToList(
                                                                          key,
                                                                          name,
                                                                          img,
                                                                          itemsData[key]
                                                                              [
                                                                              'count'],
                                                                          itemsData[key]
                                                                              [
                                                                              'size'],
                                                                          itemsData[key]
                                                                              [
                                                                              'cheeze'],
                                                                          itemsData[key]
                                                                              [
                                                                              'toppings'],
                                                                          itemsData[key]
                                                                              [
                                                                              'totalprice'],
                                                                          itemsData[key]
                                                                              [
                                                                              'itemprice'],
                                                                          tag);
                                                                    }
                                                                  }
                                                                },
                                                                child:
                                                                    const Icon(
                                                                  Icons
                                                                      .remove_rounded,
                                                                  size: 18,
                                                                  color: red,
                                                                ),
                                                              ),
                                                              //item count
                                                              Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .only(
                                                                        left: 5,
                                                                        right:
                                                                            5),
                                                                child: Text(
                                                                    itemsData[key]
                                                                            [
                                                                            'count']
                                                                        .toString(),
                                                                    style: const TextStyle(
                                                                        fontFamily:
                                                                            'Readex Pro',
                                                                        fontSize:
                                                                            12,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .w400,
                                                                        color: Colors
                                                                            .white)),
                                                              ),
                                                              //item + button
                                                              GestureDetector(
                                                                onTap: () {
                                                                  updateList(
                                                                      key,
                                                                      'count',
                                                                      itemsData[key]['count'] <
                                                                              itemLimit
                                                                          ? itemsData[key]['count'] +
                                                                              1
                                                                          : itemsData[key]
                                                                              [
                                                                              'count']);
                                                                  updateList(
                                                                      key,
                                                                      'totalprice',
                                                                      itemsData[key]
                                                                              [
                                                                              'itemprice'] *
                                                                          itemsData[key]
                                                                              [
                                                                              'count']);

                                                                  if (itemsData[
                                                                              key]
                                                                          [
                                                                          'size'] ==
                                                                      0) {
                                                                    setState(
                                                                        () {
                                                                      itemsData[key]
                                                                              [
                                                                              'size'] =
                                                                          'small';
                                                                      selectedOption[
                                                                              key] =
                                                                          'small';
                                                                    });
                                                                  }
                                                                  if (isItemAdded[
                                                                              key] !=
                                                                          null &&
                                                                      isItemAdded[
                                                                          key]) {
                                                                    addToList(
                                                                        key,
                                                                        name,
                                                                        img,
                                                                        itemsData[key]
                                                                            [
                                                                            'count'],
                                                                        itemsData[key]
                                                                            [
                                                                            'size'],
                                                                        itemsData[key]
                                                                            [
                                                                            'cheeze'],
                                                                        itemsData[key]
                                                                            [
                                                                            'toppings'],
                                                                        itemsData[key]
                                                                            [
                                                                            'totalprice'],
                                                                        itemsData[key]
                                                                            [
                                                                            'itemprice'],
                                                                        tag);
                                                                  }
                                                                },
                                                                child:
                                                                    const Icon(
                                                                  Icons
                                                                      .add_rounded,
                                                                  size: 18,
                                                                  color: red,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        //dropdown button
                                                        if (hassize == true)
                                                          Container(
                                                            color: const Color
                                                                .fromARGB(
                                                                0, 0, 0, 0),
                                                            height: 20,
                                                            width: 45,
                                                            child:
                                                                DropdownButton<
                                                                    String>(
                                                              value:
                                                                  selectedOption[
                                                                      key],
                                                              items: sizes
                                                                  .entries
                                                                  .map<DropdownMenuItem<String>>(
                                                                      (entry) {
                                                                // print(
                                                                //     'First key value is ${entry.value}');
                                                                return DropdownMenuItem<
                                                                    String>(
                                                                  value:
                                                                      entry.key,
                                                                  child: Text((entry
                                                                          .value)
                                                                      .toString()),
                                                                );
                                                              }).toList(),
                                                              onChanged:
                                                                  (value) {
                                                                setState(() {
                                                                  selectedOption[
                                                                          key] =
                                                                      value;
                                                                  updateList(
                                                                      key,
                                                                      'size',
                                                                      selectedOption[
                                                                          key]);
                                                                  // print(itemPrice[
                                                                  //     selectedOption[key]]);
                                                                  updateList(
                                                                      key,
                                                                      'itemprice',
                                                                      itemPrice[
                                                                          selectedOption[
                                                                              key]]);
                                                                  updateList(
                                                                      key,
                                                                      'totalprice',
                                                                      itemsData[key]
                                                                              [
                                                                              'itemprice'] *
                                                                          itemsData[key]
                                                                              [
                                                                              'count']);

                                                                  if (isItemAdded[
                                                                              key] !=
                                                                          null &&
                                                                      isItemAdded[
                                                                          key]) {
                                                                    addToList(
                                                                        key,
                                                                        name,
                                                                        img,
                                                                        itemsData[key]
                                                                            [
                                                                            'count'],
                                                                        itemsData[key]
                                                                            [
                                                                            'size'],
                                                                        itemsData[key]
                                                                            [
                                                                            'cheeze'],
                                                                        itemsData[key]
                                                                            [
                                                                            'toppings'],
                                                                        itemsData[key]
                                                                            [
                                                                            'totalprice'],
                                                                        itemsData[key]
                                                                            [
                                                                            'itemprice'],
                                                                        tag);
                                                                  }
                                                                  // print(
                                                                  //     selectedOption);
                                                                });
                                                                calculatePrice();
                                                              },
                                                              hint: const Text(
                                                                'select',
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .white),
                                                              ),
                                                              underline:
                                                                  Container(
                                                                      color:
                                                                          red),
                                                              elevation: 0,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          20),
                                                              dropdownColor:
                                                                  const Color
                                                                      .fromARGB(
                                                                      255,
                                                                      54,
                                                                      53,
                                                                      53),
                                                              icon: const Icon(Icons
                                                                  .arrow_drop_down),
                                                              iconEnabledColor:
                                                                  const Color
                                                                      .fromARGB(
                                                                      255,
                                                                      255,
                                                                      255,
                                                                      255),
                                                              style:
                                                                  const TextStyle(
                                                                color: Color
                                                                    .fromARGB(
                                                                        255,
                                                                        255,
                                                                        255,
                                                                        255),
                                                                fontSize: 12,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                              isExpanded: true,
                                                            ),
                                                          )
                                                        else
                                                          Container(),
                                                        const SizedBox(
                                                          width: 20,
                                                        ),
                                                      ],
                                                    ),
                                                  )),
                                              //select button
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 10, left: 15),
                                                child: GestureDetector(
                                                  onTap: () {
                                                    setState(() {
                                                      if (isSelected) {
                                                        selectedContainerIndices
                                                            .remove(index);
                                                        removeFromList(key);
                                                      } else {
                                                        selectedContainerIndices
                                                            .add(index);
                                                        if (itemsData[key]
                                                                    ['count'] ==
                                                                0 ||
                                                            itemsData[key]
                                                                    ['count'] ==
                                                                '') {
                                                          itemsData[key]
                                                              ['count'] = 1;
                                                        }
                                                        updateList(
                                                            key,
                                                            'totalprice',
                                                            itemsData[key][
                                                                    'itemprice'] *
                                                                itemsData[key]
                                                                    ['count']);

                                                        addToList(
                                                            key,
                                                            name,
                                                            img,
                                                            itemsData[key]
                                                                ['count'],
                                                            itemsData[key]
                                                                ['size'],
                                                            itemsData[key]
                                                                ['cheeze'],
                                                            itemsData[key]
                                                                ['toppings'],
                                                            itemsData[key]
                                                                ['totalprice'],
                                                            itemsData[key]
                                                                ['itemprice'],
                                                            tag);
                                                      }
                                                    });
                                                    // setState(() {
                                                    //   friesSelected =
                                                    //       !friesSelected;
                                                    // });
                                                    // selected(tag);
                                                    calculatePrice();
                                                  },
                                                  child: Container(
                                                    alignment: Alignment.center,
                                                    width: 100,
                                                    height: 30,
                                                    decoration: BoxDecoration(
                                                        border: Border.all(
                                                            color: red,
                                                            width: 1),
                                                        color: isSelected
                                                            ? red
                                                            : fill,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(20)),
                                                    child: Text(
                                                        isSelected
                                                            ? 'Selected'
                                                            : 'Select',
                                                        style: const TextStyle(
                                                            fontFamily:
                                                                'Readex Pro',
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            color:
                                                                Colors.white)),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  );
                                } else {
                                  return Container();
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                      //------------------------------
                    ],
                  ),

                  const SizedBox(
                    height: 80,
                  )
                ]),
              ),
              Positioned(
                bottom: 0,
                child: GestureDetector(
                  onTap: () {
                    addToCart();
                  },
                  child: Container(
                    alignment: Alignment.center,
                    width: MediaQuery.of(context).size.width,
                    height: 60,
                    decoration: const BoxDecoration(
                        color: red,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20),
                            topRight: Radius.circular(20))),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 2),
                      child: Text('Add to cart - PKR.${Price.toString()}',
                          style: const TextStyle(
                            fontFamily: 'Readex Pro',
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                color: secondaryTextColor,
                                offset: Offset(1, 1),
                                blurRadius: 8,
                              ),
                            ],
                          )),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
