import 'package:flutter/material.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final List<Map<String, dynamic>> orderedItems = args['cart'];
    final restaurant = args['restaurant'];

    int total = orderedItems.fold(0, (sum, item) => sum + (item['price'] as int));

    return Scaffold(
      appBar: AppBar(title: Text("Checkout - ${restaurant['name']}")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: orderedItems.length,
              itemBuilder: (context, index) {
                var item = orderedItems[index];
                return ListTile(
                  title: Text(item['name']),
                  trailing: Text("₹${item['price']}"),
                );
              },
            ),
          ),
          ListTile(
            title: Text("Total", style: TextStyle(fontWeight: FontWeight.bold)),
            trailing: Text("₹$total", style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: ElevatedButton(
              child: Text("Place Order"),
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/summary');
              },
            ),
          ),
        ],
      ),
    );
  }
}
