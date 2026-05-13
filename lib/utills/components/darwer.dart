import 'package:flutter/material.dart';
import 'package:flutter_application_1/utills/components/textwidget.dart';

import '../constant/colors.dart';

class Darwerwidget extends StatelessWidget {
  const Darwerwidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: appcolor.primary,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(20), bottomRight: Radius.circular(20))),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            DrawerHeader(
              child: Column(
                children: [
                  Textwidget(text: 'QuickBite'),
                  SizedBox(
                    height: 10,
                  ),
                  CircleAvatar(
                    radius: 45,
                    backgroundImage: AssetImage('assets/logo1.png'),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(
                Icons.home,
                color: appcolor.secondary,
                size: 18,
              ),
              title: Textwidget(
                text: 'Home',
                size: 15,
                fontWeight: FontWeight.w400,
              ),
            ),
            ListTile(
              leading: Icon(
                Icons.settings,
                color: appcolor.secondary,
                size: 18,
              ),
              title: Textwidget(
                text: 'Setting',
                size: 15,
                fontWeight: FontWeight.w400,
              ),
            ),
            ListTile(
              leading: Icon(
                Icons.inventory,
                color: appcolor.secondary,
                size: 18,
              ),
              title: Textwidget(
                text: 'Inventory',
                size: 15,
                fontWeight: FontWeight.w400,
              ),
            ),
            ListTile(
              leading: Icon(
                Icons.contact_mail_outlined,
                color: appcolor.secondary,
                size: 18,
              ),
              title: Textwidget(
                text: 'Contact',
                size: 15,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
