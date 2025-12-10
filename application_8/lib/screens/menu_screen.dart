import 'package:flutter/material.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  _MenuScreenState createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final List<Map<String, dynamic>> menuItems = [
    {
      'name': 'Pizza',
      'price': 250,
      'image': 'assets/images/pizza.jpg',
    },
    {
      'name': 'Burger',
      'price': 150,
      'image': 'assets/images/Burger.png',
    },
    {
      'name': 'Pasta',
      'price': 200,
      'image': 'assets/images/pizza.jpg', 
    },
  ];

  List<Map<String, dynamic>> cart = [];

  void addToCart(Map<String, dynamic> item) {
    setState(() {
      cart.add(item);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${item['name']} added to cart"),
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args == null || args is! Map<String, dynamic>) {
      return Scaffold(
        appBar: AppBar(title: Text("Menu")),
        body: Center(
          child: Text(
            "Restaurant data not received.\nPlease check navigation arguments.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
        ),
      );
    }

    final Map<String, dynamic> restaurant = args;

    return Scaffold(
      appBar: AppBar(title: Text("Menu - ${restaurant['name']}")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: menuItems.length,
              itemBuilder: (context, index) {
                var item = menuItems[index];
                return ListTile(
                  leading: Image.asset(
                    item['image'],
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                  title: Text(item['name']),
                  trailing: Text("₹${item['price']}"),
                  onTap: () => addToCart(item),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: ElevatedButton(
              child: Text('Go to Checkout (${cart.length})'),
              onPressed: () {
  Navigator.pushNamed(
    context,
    '/checkout',
    arguments: {
      'cart': cart,
      'restaurant': restaurant,
    },
  );
},
            ),
          ),
        ],
      ),
    );
  }
}
