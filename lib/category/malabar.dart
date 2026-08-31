import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Malabar extends StatefulWidget {
  const Malabar({super.key});

  @override
  State<Malabar> createState() => _MalabarState();
}

class _MalabarState extends State<Malabar> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(CupertinoIcons.back),
        ),
      ),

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

                _foodCard(
                  image: "assets/images/l3.png",
                  name: "BBQ Grill",
                  delivery: "15 min delivery",
                  price: "₹720",
                ),

                const SizedBox(height: 15),

                _foodCard(
                  image: "assets/images/l4.png",
                  name: "Chicken 65",
                  delivery: "20 min delivery",
                  price: "₹170",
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
              border: Border.all(
                color: Colors.brown.shade50,
              ),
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

          // Arrow icon
          const Positioned(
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
    );
  }
}