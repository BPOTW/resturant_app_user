import 'package:flutter/material.dart';
// import 'package:resturant_app/check_out.dart';
import 'colors.dart';
import 'custom_widgets.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color.fromARGB(255, 241, 241, 241),
        primary: false,
        body: SizedBox(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: Stack(
            children: [
              Container(
                width: MediaQuery.of(context).size.width,
                height: 170,
                color: Colors.amber,
              ),
              Positioned(
                top: 60,
                left: 20,
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const Row(
                    children: [
                      Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: black,
                        size: 20,
                      ),
                      SizedBox(
                        width: 15,
                      ),
                      Text(
                        'My Profile',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 130,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.width * 0.85,
                        height: 80,
                        decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: List.filled(
                            2,
                            const BoxShadow(
                              color: Colors.black12,
                              spreadRadius: 3,
                              blurRadius: 10,
                            ),
                          ),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(top: 5, left: 10),
                              child: Text(
                                '03006884579',
                                style: TextStyle(
                                  color: black,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 5, left: 10),
                              child: Text(
                                'Sultan Colony Street 1, Mian channu, Punjab, Pakistan',
                                style: TextStyle(
                                  color: secondaryTextColor,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            // Text(
                            //     'Sultan Colony Street 1, Mian channu, Punjab, Pakistan'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 250,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.width * 0.38,
                        height: 80,
                        decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: List.filled(
                            2,
                            const BoxShadow(
                              color: Colors.black12,
                              spreadRadius: 3,
                              blurRadius: 10,
                            ),
                          ),
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            CustomButton(
                                borderColor: Colors.amber,
                                fillColor: Colors.amber,
                                width: 35,
                                height: 35,
                                size: 18,
                                icon: Icons.calendar_today_rounded,
                                iconColor: white),
                            Text(
                              'My Orders',
                              style: TextStyle(
                                color: black,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.38,
                        height: 80,
                        decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: List.filled(
                            2,
                            const BoxShadow(
                              color: Colors.black12,
                              spreadRadius: 3,
                              blurRadius: 10,
                            ),
                          ),
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            CustomButton(
                                borderColor: Colors.amber,
                                fillColor: Colors.amber,
                                width: 35,
                                height: 35,
                                size: 18,
                                icon: Icons.edit,
                                iconColor: white),
                            Text(
                              'Edit Profile',
                              style: TextStyle(
                                color: black,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 350,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.width * 0.85,
                        height: 50,
                        decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: List.filled(
                            2,
                            const BoxShadow(
                              color: Colors.black12,
                              spreadRadius: 3,
                              blurRadius: 10,
                            ),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(width: 10),
                            CustomButton(
                                borderColor: Colors.amber,
                                fillColor: Colors.amber,
                                width: 35,
                                height: 35,
                                size: 18,
                                icon: Icons.access_time,
                                iconColor: white),
                            SizedBox(width: 10),
                            Text(
                              'About Us',
                              style: TextStyle(
                                color: black,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 410,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.width * 0.85,
                        height: 50,
                        decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: List.filled(
                            2,
                            const BoxShadow(
                              color: Colors.black12,
                              spreadRadius: 3,
                              blurRadius: 10,
                            ),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(width: 10),
                            CustomButton(
                                borderColor: Colors.amber,
                                fillColor: Colors.amber,
                                width: 35,
                                height: 35,
                                size: 18,
                                icon: Icons.phone,
                                iconColor: white),
                            SizedBox(width: 10),
                            Text(
                              'Contact Us',
                              style: TextStyle(
                                color: black,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 470,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.width * 0.85,
                        height: 50,
                        decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: List.filled(
                            2,
                            const BoxShadow(
                              color: Colors.black12,
                              spreadRadius: 3,
                              blurRadius: 10,
                            ),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(width: 10),
                            CustomButton(
                                borderColor: Colors.amber,
                                fillColor: Colors.amber,
                                width: 35,
                                height: 35,
                                size: 18,
                                icon: Icons.star_border_rounded,
                                iconColor: white),
                            SizedBox(width: 10),
                            Text(
                              'Rate Us',
                              style: TextStyle(
                                color: black,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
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
