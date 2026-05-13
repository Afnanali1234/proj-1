import 'package:flutter/material.dart';
import 'package:flutter_application_1/utills/components/button.dart';
import 'package:flutter_application_1/utills/components/inc-dec.dart';
import 'package:flutter_application_1/utills/components/textwidet2.dart';
import 'package:flutter_application_1/utills/components/textwidget.dart';
import 'package:flutter_application_1/utills/constant/colors.dart';

class Orderingscreen extends StatefulWidget {
  String title;
  String price;
  String img;
  String time;
  String rating;
  Orderingscreen(
      {super.key,
      required this.title,
      required this.time,
      required this.img,
      required this.rating,
      required this.price});

  @override
  State<Orderingscreen> createState() => _OrderingscreenState();
}

int price = 15;

int quantity = 1;

int get total => price * quantity;

class _OrderingscreenState extends State<Orderingscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appcolor.primary,
      body: Stack(children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              width: double.infinity,
              height: 570,
              decoration: BoxDecoration(
                  color: appcolor.secondary,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20))),
              child: Padding(
                padding: EdgeInsets.only(top: 110),
                child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Textwidget(
                          textAlign: TextAlign.start,
                          text: widget.title,
                          color: appcolor.tricolor,
                        ),
                        Textwidget(
                          text: widget.price,
                          color: appcolor.primary,
                        ),
                        Textwidget(
                          text: 'Total: \$$total.00',
                          color: appcolor.primary,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 60,
                              width: 120,
                              decoration: BoxDecoration(
                                  color: appcolor.primary,
                                  borderRadius: BorderRadius.circular(15)),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  IconButton(
                                      onPressed: () {
                                        if (quantity > 1) {
                                          setState(() {
                                            quantity--;
                                          });
                                        }
                                      },
                                      icon: Icon(
                                        Icons.remove,
                                        color: appcolor.secondary,
                                      )),
                                  Textwidget2(
                                    text: '$quantity',
                                    color: appcolor.secondary,
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        setState(() {
                                          quantity++;
                                        });
                                      },
                                      icon: Icon(
                                        Icons.add,
                                        color: appcolor.secondary,
                                      )),
                                ],
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 30,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Textwidget2(
                              text: widget.time,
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
                              text: widget.rating,
                              color: appcolor.fourcolor,
                            ),
                            SizedBox(
                              width: 100,
                            ),
                            Icon(
                              Icons.local_fire_department,
                              color: const Color.fromARGB(255, 230, 172, 0),
                            ),
                            Textwidget2(text: '200')
                          ],
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Textwidget(
                          text: 'About Food',
                          color: Colors.black,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Textwidget2(
                          text:
                              ' fresh and healthy avocado salad made with ripe avocados, crisp vegetables, and a light lemon dressing, offering a perfect balance of flavor and nutrition.........................',
                          color: appcolor.fourcolor,
                        ),
                        Buttonwidget(
                            color: appcolor.primary,
                            text: 'Add to Cart',
                            textcolor: appcolor.secondary,
                            Ontap: () {})
                      ],
                    )),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(top: 130),
          child: Container(
            alignment: Alignment.topCenter,
            child: CircleAvatar(
              radius: 100,
              backgroundImage: AssetImage(
                widget.img,
              ),
            ),
          ),
        )
      ]),
    );
  }
}
