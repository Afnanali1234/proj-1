import 'package:flutter/material.dart';
import 'package:flutter_application_1/utills/components/darwer.dart';
import 'package:flutter_application_1/utills/components/itemscontainer.dart';
import 'package:flutter_application_1/utills/components/textfieldwidget.dart';
import 'package:flutter_application_1/utills/components/textwidet2.dart';
import 'package:flutter_application_1/utills/components/textwidget.dart';
import 'package:flutter_application_1/utills/constant/colors.dart';
import 'package:flutter_application_1/views/orderingscreen.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  List foodlist = [
    {
      "title": "Avocado Salad",
      "image": "assets/logo1.png",
      "time": "20m",
      "price": "\$15",
      "rating": "4.5",
    },
    {
      "title": "French fries",
      "image": "assets/french .png",
      "time": "20m",
      "price": "\$15",
      "rating": "4.5",
    },
    {
      "title": "Burgar",
      "image": "assets/burger.png",
      "time": "20m",
      "price": "\$15",
      "rating": "4.5",
    },
    {
      "title": "Special Salad",
      "image": "assets/logo2 (2).png",
      "time": "20m",
      "price": "\$15",
      "rating": "4.5",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Darwerwidget(),
      appBar: AppBar(
        centerTitle: true,
        title: Textwidget(
          text: 'QuickBite',
          color: const Color.fromARGB(128, 77, 73, 73),
        ),
        actions: [
          Padding(
              padding: EdgeInsets.only(right: 10),
              child: CircleAvatar(
                radius: 18,
                backgroundImage: AssetImage('assets/my pic.jpeg'),
              )),
        ],
      ),
      //---------------------------------------------body
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Textwidget(
              text: 'Hi Afnan',
              color: appcolor.primary,
              size: 15,
            ),
            Textwidget(
              text: 'Find Your Food',
              color: appcolor.tricolor,
            ),
            // -----search-----------
            SizedBox(
              height: 10,
            ),
            Textfieldwidget(text: 'Search Food'),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Textwidget2(text: 'Food'),
                Textwidget2(
                  text: 'Fruit',
                  color: appcolor.fourcolor,
                ),
                Textwidget2(
                  text: 'Vegetables',
                  color: appcolor.fourcolor,
                ),
                Textwidget2(
                  text: 'Grocery',
                  color: appcolor.fourcolor,
                ),
              ],
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 9.0),
                child: GridView.builder(
                  itemCount: 4,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 20,
                      childAspectRatio: .6),
                  itemBuilder: (context, index) {
                    var item = foodlist[index];
                    return InkWell(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Orderingscreen(
                                      price: item['price'],
                                      title: item['title'],
                                      time: item['time'],
                                      rating: item['rating'],
                                      img: item['image'],
                                    )));
                      },
                      child: Itemscontainer(
                          title: item['title'],
                          image: item['image'],
                          time: item['time'],
                          price: item['price'],
                          rating: item['rating']),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
