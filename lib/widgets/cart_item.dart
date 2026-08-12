import 'package:flutter/material.dart';

class CartItem extends StatefulWidget {
  final String image;
  final String name;
  final String quantity;
  final String price;
  final String unit;

  final VoidCallback onDelete;

  const CartItem({
    super.key,
    required this.image,
    required this.name,
    required this.quantity,
    required this.price,
    required this.unit,
    required this.onDelete,
  });

  @override
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> {
  late int quantity;

  @override
  void initState() {
    super.initState();
    quantity = int.parse(widget.quantity);
  }

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: UniqueKey(),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: EdgeInsets.only(right: 12),
        color: Colors.red,
        child: Icon(Icons.delete_outline, color: Colors.white, size: 30),
      ),
      onDismissed: (direction) {
        widget.onDelete();
      },
      child: Container(
        height: 115,
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Color(0xffeeeeee))),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 90,
              height: 90,
              child: Image.asset(widget.image, fit: BoxFit.contain),
            ),
            SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.name,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff6D3805),
                    ),
                  ),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (quantity > 0) {
                            setState(() {
                              quantity--;
                            });
                          }
                        },
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              '-',
                              style: TextStyle(
                                fontSize: 20,
                                color: Color(0xff6D3805),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 12),
                      Text(quantity.toString(), style: TextStyle(fontSize: 17)),
                      SizedBox(width: 12),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            quantity++;
                          });
                        },
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              '+',
                              style: TextStyle(
                                fontSize: 20,
                                color: Color(0xff6D3805),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(widget.price, style: TextStyle(fontSize: 16)),

                Text(
                  widget.unit,
                  style: TextStyle(fontSize: 12, color: Color(0xff6D3805)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
