import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:foody/pages/cartpage.dart';
import 'package:foody/pages/home.dart';
import 'package:foody/pages/searchpage.dart';

class Bottomnavigationbar extends StatefulWidget {
  const Bottomnavigationbar({super.key});

  @override
  State<Bottomnavigationbar> createState() => _BottomnavigationbarState();
}

class _BottomnavigationbarState extends State<Bottomnavigationbar> {
  int currentIndex = 0; //initial position of the page
  final List<Widget> pages = const[
    Homepage(),
    Searchpage(),
    Cartpage(),
  ]; //Lit of the pages

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: pages[currentIndex], //which page has to be changed accordingly
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex, //
        backgroundColor: Colors.deepOrange,
        selectedItemColor: Colors.white,
        unselectedItemColor: Color(0xff6b2a02),
        onTap: (index) {
          //to change the page
          setState(() {
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
        ],
      ),
    );
  }
}
