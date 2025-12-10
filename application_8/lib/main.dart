import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/restaurant_list_screen.dart';
import 'screens/menu_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/order_summary_screen.dart';

void main() {
  runApp(FoodDeliveryApp());
}

class FoodDeliveryApp extends StatelessWidget {
  const FoodDeliveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Delivery',
      theme: ThemeData(primarySwatch: Colors.deepOrange),
      initialRoute: '/',
      routes: {
        '/': (context) => HomeScreen(),
        '/restaurants': (context) => RestaurantListScreen(),
        '/menu': (context) => MenuScreen(),
        '/checkout': (context) => CheckoutScreen(),
        '/summary': (context) => OrderSummaryScreen(),
      },
    );
  }
}
