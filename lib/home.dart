import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
import 'package:flutter_project1/widgets/category_item.dart';
import 'package:flutter_project1/widgets/deals_item.dart';

class Home extends StatelessWidget {
  Home({super.key});

  final List<String> catname = ["Fruits", "Vegetables", "Meat", "Fish"];
  final List<String> image = [
    "images/img4.png",
    "images/or.png",
    "images/meat.png",
    "images/8.png",
  ];
  final List<int> bgcolor = [0xffEDD0FF, 0xffFACCCC, 0xffFACCCC, 0xffFBC1BD];

  final List<String> fruitImage = [
    'images/11.png',
    "images/16.png",
    "images/mango.png",
    "images/kiwi.png",
  ];
  final List<String> fruitName = ['Apple', 'Strawberry', 'Mango', 'Kiwi'];
  final List<String> fruitPrice = [r'$4.99', r'$5.99', r'$4.99', r'$4.99'];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 70.0),
                  child: Image.asset("images/main.png"),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Categories",
                      style: TextStyle(
                        color: Color(0xff6D3805),
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      "see all",
                      style: TextStyle(
                        color: Color(0xffFF5E00),
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                SizedBox(
                  height: 150,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: catname.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CategoryItem(
                          image: image[index],
                          bgcolor: bgcolor[index],
                          catname: catname[index],
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 45),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Popular deals",
                      style: TextStyle(
                        color: Color(0xff6D3805),
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      "see all",
                      style: TextStyle(
                        color: Color(0xffFF5E00),
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                SizedBox(
                  height: 200,
                  child: ListView.builder(
                    itemCount: fruitName.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) => DealsItem(
                      image: fruitImage[index],
                      fruitName: fruitName[index],
                      fruitPrice: fruitPrice[index],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
