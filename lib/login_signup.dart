// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';
import 'main.dart';
import 'package:shared_preferences/shared_preferences.dart';

class login_signup extends StatefulWidget {
  const login_signup({super.key});

  @override
  State<login_signup> createState() => _login_signupState();
}

class _login_signupState extends State<login_signup> {
  final TextEditingController phone_controller = TextEditingController();
  bool continue_enable = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  void set_login_status(String key, var value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value.runtimeType == bool) {
      await prefs.setBool(key, value);
    }
  }

  void set_login_phone(var value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value.runtimeType == bool) {
      await prefs.setString('phone', value);
    }
  }

  @override
  void dispose() {
    phone_controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Stack(
          children: [
            Image.asset(
              'assets/imgs/melted_cheeze.png',
              width: double.infinity,
              fit: BoxFit.cover,
              filterQuality: FilterQuality.high,
            ),
            // Positioned(
            //   top: 70,
            //   child: SizedBox(
            //     width: MediaQuery.of(context).size.width,
            //     child: Row(
            //       mainAxisAlignment: MainAxisAlignment.center,
            //       children: [
            //         Image.asset(
            //           'assets/imgs/logo.png',
            //           width: 150,
            //           height: 150,
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
            Positioned(
              top: 240,
              child: Container(
                color: white,
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height * 0.8,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 20, left: 20),
                          child: Text(
                            'Hi, There!',
                            style: TextStyle(
                                color: black,
                                fontSize: 20,
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 5, left: 20),
                          child: Text(
                            'Enter your phone number to continue',
                            style: TextStyle(
                                color: secondaryTextColor,
                                fontSize: 13,
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                      ],
                    ),
                    // Padding(
                    //   padding: EdgeInsets.only(top: 30, left: 20),
                    //   child: Text(
                    //     'Phone Number',
                    //     style: TextStyle(
                    //         color: black,
                    //         fontSize: 15,
                    //         fontWeight: FontWeight.w500),
                    //   ),
                    // ),
                    // Padding(
                    //   padding: EdgeInsets.only(top: 10, left: 20),
                    //   child: Text('Enter your phone number to continue',
                    //       style: TextStyle()),
                    // ),
                    Padding(
                      padding: const EdgeInsets.only(top: 40),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.85,
                        child: TextFormField(
                          controller: phone_controller,
                          keyboardType: TextInputType.number,
                          maxLength: 10,
                          onTapOutside: (event) {
                            FocusScope.of(context).unfocus();
                          },
                          decoration: InputDecoration(
                            fillColor: Color.fromARGB(255, 255, 255, 255),
                            filled: true,
                            labelText: 'Phone number',
                            prefix: Padding(
                              padding: const EdgeInsets.only(right: 15),
                              child: Text('+92'),
                            ),
                            prefixStyle: const TextStyle(color: black),
                            contentPadding: EdgeInsets.only(
                              left: 10,
                            ),
                            counter: Container(),
                            labelStyle:
                                const TextStyle(color: secondaryTextColor),
                            enabledBorder: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(color: secondaryTextColor),
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(color: secondaryTextColor),
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                          ),
                          style: const TextStyle(color: black, fontSize: 14),
                          onChanged: (value) {
                            if (value.length == 10) {
                              setState(() {
                                continue_enable = true;
                              });
                            }
                          },
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        if (continue_enable == true) {
                          set_login_status('is_logged_in', true);
                          set_login_phone('0${phone_controller.value.text}');
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const MyHomePage(
                                      title: 'home',
                                    )),
                          );
                        }
                      },
                      child: Container(
                        width: MediaQuery.of(context).size.width * 0.85,
                        height: 50,
                        decoration: BoxDecoration(
                            color: continue_enable ? Colors.amber : white,
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: Colors.amber,
                            )),
                        child: Center(
                          child: Text(
                            'Continue',
                            style: GoogleFonts.poppins(
                                color: continue_enable
                                    ? white
                                    : secondaryTextColor,
                                fontSize: 15,
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 40),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: MediaQuery.of(context).size.width * 0.36,
                            decoration: BoxDecoration(
                                border: Border(
                              bottom:
                                  BorderSide(color: Colors.black12, width: 1.0),
                            )),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 10, right: 10),
                            child: Text(
                              'OR',
                              style: TextStyle(
                                  color: secondaryTextColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                          Container(
                            width: MediaQuery.of(context).size.width * 0.36,
                            decoration: BoxDecoration(
                                border: Border(
                              bottom:
                                  BorderSide(color: Colors.black12, width: 1.0),
                            )),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 40),
                      child: InkWell(
                        onTap: () {},
                        child: Container(
                          width: MediaQuery.of(context).size.width * 0.85,
                          height: 50,
                          decoration: BoxDecoration(
                              color: Color.fromARGB(26, 192, 192, 192),
                              border: Border.all(
                                color: secondaryTextColor,
                              ),
                              borderRadius: BorderRadius.circular(5)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.network(
                                  'http://pngimg.com/uploads/google/google_PNG19635.png',
                                  fit: BoxFit.cover),
                              Text(
                                'Continue with Google',
                                style: GoogleFonts.poppins(
                                    color: Colors.black87,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500),
                              ),
                            ],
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
    );
  }
}
