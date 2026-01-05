import 'package:flutter/material.dart';
import 'facebookHome.dart';

class FacebookHomeScreen extends StatefulWidget {
  @override
  State<FacebookHomeScreen> createState() => _FacebookHomeScreenState();
}

class _FacebookHomeScreenState extends State<FacebookHomeScreen> {

  final List<Widget> screens = const [
    FacebookHomeTab(),
    Center(
      child: Text(
        "Reels Page",
        style: TextStyle(color: Colors.white, fontSize: 38, fontWeight: FontWeight.bold),
      ),
    ),
    Center(
      child: Text(
        "friends Page",
        style: TextStyle(color: Colors.white, fontSize: 38, fontWeight: FontWeight.bold),
      ),
    ),
    Center(
      child: Text(
        "Marketplace Page",
        style: TextStyle(color: Colors.white, fontSize: 38, fontWeight: FontWeight.bold),
      ),
    ),
    Center(
      child: Text(
        "Notifications Page",
        style: TextStyle(color: Colors.white, fontSize: 38, fontWeight: FontWeight.bold),
      ),
    ),
    Center(
      child: Text(
        "Menu Page",
        style: TextStyle(color: Colors.white, fontSize: 38, fontWeight: FontWeight.bold),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: screens.length,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: const Text(
            "Facebook",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: Colors.white),
          ),
          actions: [
            IconButton(icon: const Icon(Icons.search,color: Colors.white), onPressed: () {}),
            IconButton(icon: const Icon(Icons.message,color: Colors.white), onPressed: () {}),
          ],
         bottom: const TabBar(
  labelColor: Colors.white,            
  unselectedLabelColor: Colors.grey,   
  indicatorColor: Colors.white,
  tabs: [
    Tab(icon: Icon(Icons.home)),
    Tab(icon: Icon(Icons.video_library)),
    Tab(icon: Icon(Icons.group)),
    Tab(icon: Icon(Icons.shop_2)),
    Tab(icon: Icon(Icons.notifications)),
    Tab(icon: Icon(Icons.menu)),
  ],
),

        ),
        body: Container(
          color: Colors.black,
          child: TabBarView(
            children: screens,
          ),
        ),
      ),
    );
  }
}
