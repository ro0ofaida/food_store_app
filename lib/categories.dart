import 'package:flutter_project1/widgets/category_item.dart';
import 'package:flutter/material.dart';

class CategoriesScreen extends StatelessWidget {
  CategoriesScreen({super.key});

  final List<String> categName = [
    'Fruits',
    'Vegetables',
    'Meat',
    'Fish',
    'Sea Food',
    'Juice',
    'Egg & Milk',
    'Ice Cream',
    'Cake',
    'Bread',
    'Snacks',
    'Chocolate',
    'Biscuits',
    'Coffee',
    'Water',
    "soft drinks",
    'Sauces',
    'Pet Food',
  ];
  final List<String> categImage = [
    'images/img4.png',
    'images/or.png',
    'images/meat.png',
    'images/8.png',
    'images/10.png',
    'images/12.png',
    'images/img6.png',
    'images/9.png',
    'images/cake.png',
    'images/bread.png',
    'images/snacks.png',
    'images/chocolate.png',
    'images/biscuits.png',
    'images/coffe.png',
    'images/water.png',
    'images/soft.png',
    'images/sauce.png',
    'images/pet food.png',
  ];
  final List<int> bgColor = [
    0xffEDD0FF,
    0xffFFD9BA,
    0xffFACCCC,
    0xffFACCCC,
    0xffEDD0FF,
    0xffFFD9BA,
    0xffFACCCC,
    0xffFACCCC,
    0xffEDD0FF,
    0xffFFD9BA,
    0xffFACCCC,
    0xffFACCCC,
    0xffEDD0FF,
    0xffFFD9BA,
    0xffFACCCC,
    0xffFACCCC,
    0xffEDD0FF,
    0xffEDD0FF,
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(
            'Categories',
            style: TextStyle(
              color: Color(0xffFF5E00),
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.white,
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(75),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextFormField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color(0xffF3F3F3),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xffFF5E00)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xffF3F3F3)),
                  ),
                  hintText: 'Search',
                ),
              ),
            ),
          ),
        ),
        body: GridView.builder(
          itemCount: categName.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
          ),
          itemBuilder: (context, index) => CategoryItem(
            image: categImage[index],
            catname: categName[index],
            bgcolor: bgColor[index],
          ),
        ),
      ),
    );
  }
}
