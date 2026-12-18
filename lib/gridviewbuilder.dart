import 'package:flutter/material.dart';

class ProductPage extends StatelessWidget {
  final List<String> products = [
    "Apple",
    "Orange",
    "Mango",
    "Banana",
    "Grapes",
    "Pineapple",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Products")),

      body: Padding(
        padding: EdgeInsets.all(10),

        child: GridView.builder(
          itemCount: products.length,

          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1,
          ),

          itemBuilder: (context, index) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.orange.shade100,
                borderRadius: BorderRadius.circular(10),
              ),

              child: Center(
                child: Text(
                  products[index],
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
