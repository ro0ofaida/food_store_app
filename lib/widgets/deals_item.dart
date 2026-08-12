import 'package:flutter/material.dart';

class DealsItem extends StatelessWidget {
  const DealsItem({
    super.key,
    required this.image,
    required this.fruitName,
    required this.fruitPrice,
  });
  final String image;
  final String fruitName;
  final String fruitPrice;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      padding: EdgeInsets.all(8),
      margin: EdgeInsets.only(right: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: Image.asset(image)),
          Text(
            fruitName,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xff6D3805),
            ),
          ),
          Text('1kg,priceg', style: TextStyle(color: Color(0xff929292))),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                fruitPrice,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Color(0xffFF5E00),
                ),
              ),
              CircleAvatar(
                backgroundColor: Color(0xff3AA14C),
                child: Icon(Icons.add, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
