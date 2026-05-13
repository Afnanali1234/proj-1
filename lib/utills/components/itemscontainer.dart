import 'package:flutter/material.dart';
import 'package:flutter_application_1/utills/components/textwidet2.dart';

import '../constant/colors.dart';
import 'textwidget.dart';

class Itemscontainer extends StatelessWidget {
  final String title;
  final String image;
  final String time;
  final String rating;
  final String price;
  const Itemscontainer(
      {super.key,
      required this.title,
      required this.image,
      required this.time,
      required this.rating,
      this.price = '\$15.00'});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.topCenter,
      height: 270,
      width: 160,
      decoration: BoxDecoration(
        color: const Color.fromARGB(82, 194, 218, 187),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //image--------------------------------------
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Image(
                  height: 150,
                  width: 150,
                  image: AssetImage(
                    image,
                  )),
            ),
          ),
          //-----item name=======================
          Center(
            child: Textwidget(
              text: title,
              color: appcolor.tricolor,
              size: 20,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Textwidget2(
                  text: time,
                  color: appcolor.fourcolor,
                ),
                SizedBox(
                  width: 50,
                ),
                Icon(
                  Icons.star,
                  color: Colors.amber,
                  size: 20,
                ),
                Textwidget2(
                  text: rating,
                  color: appcolor.fourcolor,
                ),
                // -----------------
              ],
            ),
          ),
          Textwidget2(
            text: price,
            color: Colors.black,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 130),
            child: Container(
              height: 30,
              width: 30,
              decoration: BoxDecoration(
                color: appcolor.primary,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10)),
              ),
              child: Center(
                  child: IconButton(
                      constraints: BoxConstraints(),
                      alignment: Alignment.center,
                      onPressed: () {
                        // Navigator.push(
                        //     context,
                        //     MaterialPageRoute(
                        //         builder: (context) => Orderingscreen()));
                      },
                      icon: Icon(
                        Icons.add,
                        size: 18,
                        color: appcolor.secondary,
                      ))),
            ),
          )
        ],
      ),
    );
  }
}
