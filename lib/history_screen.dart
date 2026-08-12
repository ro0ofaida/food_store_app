import 'package:flutter/material.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.only(top: 20),
      children: [
        ListTile(
          leading: Container(
            width: 65,
            height: 65,
            decoration: BoxDecoration(
              color: Color(0xffF37A20),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.shopping_basket_outlined,
              color: Colors.white,
              size: 30,
            ),
          ),
          title: Text(
            'Order #345',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xff804F1E),
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Delivered',
                style: TextStyle(
                  color: Color(0xff5EC401),
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
              Text(
                'October 26, 2014',
                style: TextStyle(
                  color: Color(0xff804F1E),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          trailing: Text(
            '\$700',
            style: TextStyle(
              color: Color(0xffF37A20),
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),

        ListTile(
          leading: Container(
            width: 65,
            height: 65,
            decoration: BoxDecoration(
              color: Color(0xffF37A20),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.shopping_basket_outlined,
              color: Colors.white,
              size: 30,
            ),
          ),
          title: Text(
            'Order #346',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xff804F1E),
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Cancelled',
                style: TextStyle(
                  color: Color(0xffF2110D),
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
              Text(
                'October 14, 2016',
                style: TextStyle(
                  color: Color(0xff804F1E),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          trailing: Text(
            '\$452',
            style: TextStyle(
              color: Color(0xffF37A20),
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),

        ListTile(
          leading: Container(
            width: 65,
            height: 65,
            decoration: BoxDecoration(
              color: Color(0xffF37A20),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.shopping_basket_outlined,
              color: Colors.white,
              size: 30,
            ),
          ),
          title: Text(
            'Order #347',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xff804F1E),
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Delivered',
                style: TextStyle(
                  color: Color(0xff5EC401),
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
              Text(
                'July 26, 2017',
                style: TextStyle(
                  color: Color(0xff804F1E),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          trailing: Text(
            '\$281',
            style: TextStyle(
              color: Color(0xffF37A20),
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
