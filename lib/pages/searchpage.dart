import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:foody/productlist/l1p.dart';

class Searchpage extends StatefulWidget {
  const Searchpage({super.key});

  @override
  State<Searchpage> createState() => _SearchpageState();
}

class _SearchpageState extends State<Searchpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Column(
            children: [
              // Search Bar
              TextField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(
                    CupertinoIcons.search,
                    color: Colors.grey,
                  ),
                  hintText: 'Search food',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // Search Card 1
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            height: 200,
                            width: 390,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.brown.shade50),
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.orange.shade50,
                            ),
                            child: Row(
                              children: [
                                Container(
                                  height: 200,
                                  width: 180,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    image: const DecorationImage(
                                      image: AssetImage("assets/images/l1.png"),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                  
                                Padding(
                                  padding: const EdgeInsets.only(
                                    left: 10,
                                    top: 55,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Chicken Biriyani",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        "15 min delivery",
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.grey,
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        "₹220",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                  
                          Positioned(
                            right: 15,
                            bottom: 15,
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push (context, MaterialPageRoute(builder: (context) => l1p()));
                              },
                              child: Icon(
                                Icons.navigate_next_rounded,
                                color: Colors.deepOrange,
                                size: 40,
                              ),
                            ),
                          ),
                        ],
                      ),
                  
                      const SizedBox(height: 15),
                  
                      // Search Card 2
                      Stack(
                        children: [
                          Container(
                            height: 200,
                            width: 390,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.brown.shade50),
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.orange.shade50,
                            ),
                            child: Row(
                              children: [
                                Container(
                                  height: 200,
                                  width: 180,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    image: const DecorationImage(
                                      image: AssetImage("assets/images/l2.png"),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                  
                                Padding(
                                  padding: const EdgeInsets.only(
                                    left: 10,
                                    top: 55,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Beef Burger",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        "15 min delivery",
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.grey,
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        "₹190",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                  
                          Positioned(
                            right: 15,
                            bottom: 15,
                            child: Icon(
                              Icons.navigate_next_rounded,
                              color: Colors.deepOrange,
                              size: 40,
                            ),
                          ),
                        ],
                      ),
                  
                      const SizedBox(height: 15),
                  
                      // Search Card 3
                      Stack(
                        children: [
                          Container(
                            height: 200,
                            width: 390,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.brown.shade50),
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.orange.shade50,
                            ),
                            child: Row(
                              children: [
                                Container(
                                  height: 200,
                                  width: 180,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    image: const DecorationImage(
                                      image: AssetImage("assets/images/l3.png"),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                  
                                Padding(
                                  padding: const EdgeInsets.only(
                                    left: 10,
                                    top: 55,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "BBQ Grill",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        "15 min delivery",
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.grey,
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        "₹720",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                  
                          Positioned(
                            right: 15,
                            bottom: 15,
                            child: Icon(
                              Icons.navigate_next_rounded,
                              color: Colors.deepOrange,
                              size: 40,
                            ),
                          ),
                        ],
                      ),
                  
                      const SizedBox(height: 15),
                  
                      // Search Card 4
                      Stack(
                        children: [
                          Container(
                            height: 200,
                            width: 390,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.brown.shade50),
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.orange.shade50,
                            ),
                            child: Row(
                              children: [
                                Container(
                                  height: 200,
                                  width: 180,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    image: const DecorationImage(
                                      image: AssetImage("assets/images/l4.png"),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                  
                                Padding(
                                  padding: const EdgeInsets.only(
                                    left: 10,
                                    top: 55,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Chicken 65",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        "20 min delivery",
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.grey,
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        "₹170",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                  
                          Positioned(
                            right: 15,
                            bottom: 15,
                            child: Icon(
                              Icons.navigate_next_rounded,
                              color: Colors.deepOrange,
                              size: 40,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                    ],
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
