import 'package:flutter/material.dart';
import 'package:flutter_application_1/utills/components/button.dart';
import 'package:flutter_application_1/utills/components/logo.dart';
import 'package:flutter_application_1/utills/components/textwidget.dart';
import 'package:flutter_application_1/utills/constant/colors.dart';
import 'package:flutter_application_1/views/homeScreen.dart';

class OnbordingScreen extends StatefulWidget {
  const OnbordingScreen({super.key});

  @override
  State<OnbordingScreen> createState() => _OnbordingScreenState();
}

class _OnbordingScreenState extends State<OnbordingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appcolor.primary,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 80),
            child: Logowidget(imagepath: 'assets/logo1.png'),
          ),
          SizedBox(
            height: 25,
          ),
          Center(child: Textwidget(text: 'Fast delivery at \n your door step')),
          SizedBox(height: 10),
          Center(
            child: Textwidget(
              text:
                  'Home delivery and online reservation \n      system for restaurant & cafe',
              size: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(
            height: 60,
          ),
          Buttonwidget(
              text: 'Lets Explore',
              Ontap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => Homescreen()));
              }),
        ],
      ),
    );
  }
}
