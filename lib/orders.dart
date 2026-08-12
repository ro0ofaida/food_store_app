import 'package:flutter/material.dart';
import 'package:flutter_project1/History_screen.dart';
import 'package:flutter_project1/ongoing_screen.dart';

class Orders extends StatelessWidget {
  const Orders({super.key});
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          title: Text(
            'Orders',
            style: TextStyle(
              color: Color(0xffFF5E00),
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),

          bottom: TabBar(
            tabs: [
              Tab(child: Text("Ongoing", style: TextStyle(fontSize: 17))),

              Tab(child: Text("History", style: TextStyle(fontSize: 17))),
            ],
            labelColor: Color(0xffFF5E00),
            unselectedLabelColor: Colors.grey,
            indicatorColor: Color(0xffFF5E00),
          ),
        ),
        body: TabBarView(children: [OngoingScreen(), HistoryScreen()]),
      ),
    );
  }
}
