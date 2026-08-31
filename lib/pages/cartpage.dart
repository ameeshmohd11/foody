import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:foody/pages/home.dart';
import 'package:foody/pages/searchpage.dart';

class Cartpage extends StatefulWidget {
  const Cartpage({super.key});

  @override
  State<Cartpage> createState() => _CartpageState();
}

class _CartpageState extends State<Cartpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: SingleChildScrollView(
            child: Column(
              children: [
                _foodCard(
                  image: "assets/images/l1.png",
                  name: "Chicken Biriyani",
                  delivery: "15 min delivery",
                  price: "₹220",
                ),

                const SizedBox(height: 15),

                _foodCard(
                  image: "assets/images/l2.png",
                  name: "Beef Burger",
                  delivery: "15 min delivery",
                  price: "₹190",
                ),

                const SizedBox(height: 15),


              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _foodCard({
    required String image,
    required String name,
    required String delivery,
    required String price,
  }) {
    return SizedBox(
      height: 200,
      width: double.infinity,
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.brown.shade50),
              borderRadius: BorderRadius.circular(20),
              color: Colors.orange.shade50,
            ),
            child: Row(
              children: [
                // Food Image
                Container(
                  height: 200,
                  width: 180,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: DecorationImage(
                      image: AssetImage(image),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // Food Details
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: 10,
                      top: 55,
                      right: 45,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),

                        const SizedBox(height: 8),

                        Text(
                          delivery,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          price,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          //QUANTITY
          Positioned(
            right: 10,
            bottom: 10,
            child: Container(
              //container main--------------------------
              height: 27,
              width: 70.7,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.red),
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                //quant row----------------------------------
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    //first minus
                    backgroundColor: Colors.white,
                    child: Icon(CupertinoIcons.minus, color: Colors.deepOrange,),
                    radius: 15,
                  ),
                  Text("1"), //text
                  CircleAvatar(
                    //second plus
                     backgroundColor: Colors.deepOrange,
                    child: Icon(CupertinoIcons.plus, color: Colors.white,),
                    radius: 15,
                  ),
                ],
              ),
            ),
          ),
          // Arrow icon
          // const Positioned(
          //   right: 15,
          //   bottom: 15,
          //   child: Icon(Icons.add, color: Colors.deepOrange),
          // ),
        ],
      ),
    );
  }
}
