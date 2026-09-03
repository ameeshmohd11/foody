import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../login.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(CupertinoIcons.back),
        ),
        title: Text(
          "Profie",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.deepOrange,
          ),
        ),
        centerTitle: true, //Tomake title in center
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              height: 170,
              width: double.infinity,
              padding: EdgeInsets.only(left: 20),
              decoration: BoxDecoration(
                color: Colors.deepOrange,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  //profile picture
                  CircleAvatar(
                    radius: 70,
                    backgroundImage: AssetImage("assets/images/l3.png"),
                  ),
                  SizedBox(width: 5),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          // row for the name and tick mark icon
                          children: [
                            Text(
                              // Main Profile user Name
                              "Harold James",
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 20,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: 10),
                            Icon(
                              CupertinoIcons.star_circle_fill,
                              color: Colors.white,
                            ),
                          ],
                        ),

                        Text(
                          // user email id
                          "haroldjames@gmail.com",
                          style: TextStyle(color: Colors.white),
                        ),
                        Divider(color: Colors.orangeAccent, height: 1),
                      ],
                    ),
                  ),
                ],
              ), //main credentials profile row
            ), //credentials contianer
            SizedBox(height: 10),
            //--------------------------------------
            Column(
              children: [
                SizedBox(height: 5),
                ListTile(
                  //List 1
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: Colors.blueGrey),
                    borderRadius: BorderRadiusGeometry.circular(23),
                  ),
                  tileColor: Colors.white,
                  title: Text(
                    "Payment Cards",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("Add a credit or debit"),
                  trailing: Icon(CupertinoIcons.right_chevron),
                ),

                //---------------------------------------
                SizedBox(height: 5),
                ListTile(
                  //List 2
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: Colors.blueGrey),
                    borderRadius: BorderRadiusGeometry.circular(23),
                  ),
                  // leading: Icon(CupertinoIcons.location),
                  tileColor: Colors.white,
                  title: Text(
                    "Address",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("Add or edit delivery address"),
                  trailing: Icon(CupertinoIcons.right_chevron),
                ),
                //----------------------------------------------
                SizedBox(height: 5),
                ListTile(
                  //List 4
                  //Rounded Radius
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: Colors.blueGrey),
                    borderRadius: BorderRadiusGeometry.circular(23),
                  ),
                  tileColor: Colors.white,
                  title: Text(
                    "Refer Friends",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "Get 10.00 FREE",
                    style: TextStyle(
                      color: Colors.deepOrange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  trailing: Icon(CupertinoIcons.right_chevron),
                ),
                SizedBox(height: 5),
                //////////////////////////
                ListTile(
                  //List Settings
                  //Rounded Radius
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: Colors.deepOrange),
                    borderRadius: BorderRadiusGeometry.circular(23),
                  ),
                  leading: Icon(CupertinoIcons.settings),
                  tileColor: Colors.white,
                  title: Text(
                    "Settings",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  trailing: Icon(CupertinoIcons.right_chevron),
                ),
                ///////////////////////
                SizedBox(height: 5),
                ListTile(
                  //List Settings
                  //Rounded Radius
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: Colors.deepOrange),
                    borderRadius: BorderRadiusGeometry.circular(23),
                  ),
                  leading: Icon(CupertinoIcons.info_circle_fill),
                  tileColor: Colors.white,
                  title: Text(
                    "Terms of use",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  trailing: Icon(CupertinoIcons.right_chevron),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          //Elevated button style
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepOrange,
            foregroundColor: Colors.white,
          ),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => Loginpage()),
              (route) => false,
            );
          },
          child: Text("Log out"),
        ),
      ),
    );
  }
}
