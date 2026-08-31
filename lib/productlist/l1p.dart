import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_stars/flutter_rating_stars.dart';

import '../category/maind.dart';
import '../category/malabar.dart';
import '../restdetails/restdet1.dart';

class l1p extends StatefulWidget {
  const l1p({super.key});

  @override
  State<l1p> createState() => _l1pState();
}

class _l1pState extends State<l1p> {
  double value = 4;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   backgroundColor: Colors.transparent,
      //   leading: IconButton(onPressed: (){
      //     Navigator.pop(context);
      //   }, icon: Icon(CupertinoIcons.back)),
      // ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // =========================
              // TOP IMAGE + RESTAURANT CARD
              // =========================
              Stack(
                clipBehavior: Clip.none,
                children: [
                  // Restaurant Image
                  Container(
                    height: 500,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("assets/images/l1.png"),
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                      ),
                    ),
                  ),
                  // Back------------------------------------------------
                  Positioned(
                    top: 30,
                    left: 20,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Icon(Icons.arrow_back),
                    ),
                  ),
                  // Restaurant Name Container
                  Positioned(
                    bottom: -70,
                    left: 10,
                    right: 10,
                    child: Container(
                      height: 99,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 20,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.deepOrange,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Restaurant Name
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  "Hotel Rahmath",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 23,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const Text(
                                  "Indian ~ Arabic ~ Chinese",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 10),

                          // View Details
                          ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => restdet1(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.deepOrange,
                              elevation: 0,
                            ),
                            child: const Text("View details"),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              // Space for overlapping restaurant card
              const SizedBox(height: 90),

              // =========================
              // RESTAURANT DETAILS
              // =========================
              Padding(
                padding: const EdgeInsets.only(left: 13, right: 13, bottom: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Food Name
                    const Text(
                      "Rahmath Biryani",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                      ),
                    ),

                    const SizedBox(height: 2),

                    // Rating
                    RatingStars(
                      value: value,
                      onValueChanged: (v) {
                        setState(() {
                          value = v;
                        });
                      },
                      starBuilder: (index, color) =>
                          Icon(Icons.star, color: color),
                      starCount: 5,
                      starSize: 20,
                      valueLabelColor: const Color(0xff3E3E3E),
                      valueLabelTextStyle: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                      ),
                      valueLabelRadius: 10,
                      maxValue: 5,
                      starSpacing: 2,
                      maxValueVisibility: true,
                      valueLabelVisibility: true,
                      animationDuration: const Duration(milliseconds: 1000),
                      valueLabelPadding: const EdgeInsets.symmetric(
                        vertical: 1,
                        horizontal: 8,
                      ),
                      valueLabelMargin: const EdgeInsets.only(right: 8),
                      starOffColor: const Color(0xffe7e8ea),
                      starColor: CupertinoColors.systemYellow,
                    ),

                    const SizedBox(height: 10),

                    // About
                    const Text(
                      "About",
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      "A flavorful Malabar dum biriyani served with one juicy "
                      "chicken piece, a small portion of chicken 65, a boiled "
                      "egg, all garnished with fresh herbs and fried onions. "
                      "A complete meal for biriyani lovers.",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),

                    const SizedBox(height: 15),

                    // Navigation Buttons
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => Maind()),
                            );
                          },
                          child: const Text("Main"),
                        ),

                        const SizedBox(width: 10),

                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Malabar(),
                              ),
                            );
                          },
                          child: const Text("Malabar"),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      // =========================
      // BOTTOM CART BAR
      // =========================
      bottomNavigationBar: SafeArea(
        child: Container(
          height: 70,
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          decoration: const BoxDecoration(
            color: Colors.transparent,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8,
                offset: Offset(0, -2),
              ),
            ],
          ),
          child: Row(
            children: [
              // Price
              Expanded(
                child: RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: "₹220",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextSpan(
                        text: " /per plate",
                        style: TextStyle(
                          color: Colors.deepOrange,
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Add To Cart
              SizedBox(
                height: 45,
                width: 125,
                child: ElevatedButton(
                  onPressed: () {
                    // Add to cart
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff007A4D),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "Add To Cart",
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
