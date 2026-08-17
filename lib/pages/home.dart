import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.location_pin),
            const SizedBox(width: 4),
            const Text('Kozhikode'),
            const Icon(Icons.arrow_drop_down),
          ],
        ),

        centerTitle: false,
        foregroundColor: Colors.white,
        backgroundColor: Colors.deepOrange,

        actions: [const Icon(CupertinoIcons.profile_circled)],

        actionsPadding: const EdgeInsets.all(7),
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              "assets/images/Firstimage.png",
              height: 210,
              width: double.infinity,
            ),
            SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // image 1 Burger
                  Column(
                    children: [
                      Image.asset(
                        "assets/images/1.png",
                        height: 104,
                        width: 104,
                      ),
                      Text(
                        "Burger",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Image.asset(
                        "assets/images/2.png",
                        height: 104,
                        width: 104,
                      ),
                      Text(
                        "Pizza",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Image.asset(
                        "assets/images/3.png",
                        height: 104,
                        width: 104,
                      ),
                      Text(
                        "Salad",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Image.asset(
                        "assets/images/4.png",
                        height: 104,
                        width: 104,
                      ),
                      Text(
                        "Sushi",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Image.asset(
                        "assets/images/5.png",
                        height: 104,
                        width: 104,
                      ),
                      Text(
                        "Sandwich",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 21),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Top picks on Foody",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),

                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: CupertinoColors.systemYellow,
                    foregroundColor: Colors.black,
                    elevation: 2,
                  ),
                  onPressed: () {},
                  child: Text('See all'),
                ),
              ],
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Stack(
                    children: [
                      Image.asset("assets/images/l1.png", height: 290),
                      Positioned(
                        left: 12,
                        bottom: 90,
                        child: Text(
                          "Cheese Burger",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: 12,
                  ),
                  Stack(
                    children: [
                      Image.asset("assets/images/l2.png", height: 290),
                      Positioned(
                        left: 12,
                        bottom: 90,
                        child: Text(
                          "Beef Burger",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: 12,
                  ),
                  Stack(
                    children: [
                      Image.asset("assets/images/l3.png", height: 290),
                      Positioned(
                        left: 12,
                        bottom: 90,
                        child: Text(
                          "Biriyani",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
