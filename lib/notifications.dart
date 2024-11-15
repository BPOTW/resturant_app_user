import 'package:flutter/material.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:firebase_database/firebase_database.dart';
// import 'package:resturant_app/custom_widgets.dart';
import 'colors.dart';

final DatabaseReference databaseReferencenotification =
    FirebaseDatabase.instance.ref().child('users/03006884579/notifications');

class notifications extends StatefulWidget {
  const notifications({super.key});

  @override
  State createState() => notificationsState();
}

class notificationsState extends State<notifications> {
  @override
  void setState(VoidCallback fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

//------not used-------
  Future deletedSuccessfuly() {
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
                child: const Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 20),
                      child: Center(
                        child: Text('Deleted Successfully',
                            style: TextStyle(
                                color: white,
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

  Future deleteNotification(String id) async {
    print(id);
    await databaseReferencenotification
        .child(id)
        .update({'delete': true}).then((_) {
      return deletedSuccessfuly();
    }).catchError((error) {
      // print('Failed to add item: $error');
      return error();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color:
          isDarkMode ? const Color.fromARGB(255, 12, 12, 12) : background_white,
      child: SafeArea(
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
                      child: Text('Notifications',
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
                    query: databaseReferencenotification,
                    itemBuilder: (BuildContext context, DataSnapshot snapshot,
                        Animation<double> animation, index) {
                      Map data = snapshot.value as Map;
                      String key = snapshot.key ?? 'Null';
                      String title = data['title'];
                      String description = data['description'];
                      // String tag = data['tag'];
                      bool delete = data['delete'];
                      // String time = data['date'];

                      print(data);

                      return Container(
                          child: !delete
                              ? Padding(
                                  padding: const EdgeInsets.only(
                                      top: 5, left: 10, right: 10),
                                  child: Dismissible(
                                    onDismissed: (direction) {
                                      deleteNotification(key);
                                    },
                                    background: Container(
                                      color: red,
                                      child: const Icon(Icons.delete),
                                    ),
                                    key: ValueKey(snapshot.key),
                                    child: Card(
                                      color: isDarkMode
                                          ? const Color.fromARGB(
                                              255, 53, 53, 53)
                                          : white,
                                      elevation: 4,
                                      child: Column(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                top: 8, left: 10),
                                            child: Row(
                                              children: [
                                                Icon(
                                                  Icons.info_outline,
                                                  color: isDarkMode
                                                      ? white
                                                      : Colors.amber,
                                                ),
                                                const SizedBox(
                                                  width: 8,
                                                ),
                                                Text(
                                                  title,
                                                  style: TextStyle(
                                                      color: isDarkMode
                                                          ? white
                                                          : black,
                                                      fontSize: 15),
                                                )
                                              ],
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                left: 20,
                                                top: 5,
                                                bottom: 7,
                                                right: 5),
                                            child: SizedBox(
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .width -
                                                  40,
                                              child: Text(
                                                description,
                                                style: TextStyle(
                                                    color: isDarkMode
                                                        ? Colors.white70
                                                        : secondaryTextColor,
                                                    fontSize: 12),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ))
                              : Container());
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
