import 'package:flutter/material.dart';
import 'package:flutter_project1/widgets/cart_item.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  List<Map<String, String>> cartItems = [
    {
      'image': 'images/11.png',
      'name': 'Red Apple',
      'quantity': '0',
      'price': '\$4.99',
      'unit': 'kg',
    },
    {
      'image': 'images/banana.png',
      'name': 'Original Banana',
      'quantity': '0',
      'price': '\$5.99',
      'unit': 'kg',
    },
    {
      'image': 'images/avocado.png',
      'name': 'Avocado Bowl',
      'quantity': '0',
      'price': '\$24',
      'unit': 'st',
    },
    {
      'image': 'images/salamon.png',
      'name': 'Salmon',
      'quantity': '0',
      'price': '\$50',
      'unit': 'kg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: Color(0xffFF5E00),
            size: 20,
          ),
        ),
        title: Text(
          'Cart',
          style: TextStyle(
            color: Color(0xffFF5E00),
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: cartItems.length,
                itemBuilder: (context, index) {
                  return CartItem(
                    image: cartItems[index]['image']!,
                    name: cartItems[index]['name']!,
                    quantity: cartItems[index]['quantity']!,
                    price: cartItems[index]['price']!,
                    unit: cartItems[index]['unit']!,
                    onDelete: () {
                      setState(() {
                        cartItems.removeAt(index);
                      });
                    },
                  );
                },
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              width: 400,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffFF5E00),
                  fixedSize: const Size.fromHeight(50),
                ),
                child: Text(
                  'CheckOut',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
