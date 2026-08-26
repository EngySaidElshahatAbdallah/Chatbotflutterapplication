import 'package:flutter/material.dart';

import 'welcome_screen/welcome_screen.dart';
import 'sign_in_screen/sign_in_screen.dart';
import 'sign_up_screen/sign_up_screen.dart';
import 'home_screen/home_screen.dart';
import 'categories_screen/categories_screen.dart';
import 'cart_screen/cart_screen.dart';
import 'orders_screen/orders_screen.dart';
import 'profile_screen/profile_screen.dart';
import 'chat_screen/chat_screen.dart';

const Color orange = Color(0xFFFF5A00);

const Color brown = Color(0xFF7B430D);

class Product {
  final String name;

  final String image;

  final double price;

  final String unit;

  const Product({
    required this.name,
    required this.image,
    required this.price,
    required this.unit,
  });
}

class CartItem {
  final Product product;

  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });

  double get total => product.price * quantity;
}

class AppState extends ChangeNotifier {
  final List<CartItem> cart = [
    CartItem(
      product: const Product(
        name: 'Red Apple',
        image: 'assets/images/apple.png',
        price: 4.99,
        unit: 'kg',
      ),
      quantity: 2,
    ),

    CartItem(
      product: const Product(
        name: 'Original Banana',
        image: 'assets/images/banana.png',
        price: 5.99,
        unit: 'kg',
      ),
      quantity: 2,
    ),

    CartItem(
      product: const Product(
        name: 'Avocado Bowl',
        image: 'assets/images/avocado.png',
        price: 24,
        unit: 'st',
      ),
      quantity: 1,
    ),

    CartItem(
      product: const Product(
        name: 'Salmon',
        image: 'assets/images/salmon.png',
        price: 50,
        unit: 'kg',
      ),
      quantity: 2,
    ),
  ];

  void addProduct(Product product) {
    final index = cart.indexWhere(
          (item) =>
      item.product.name == product.name,
    );

    if (index == -1) {
      cart.add(
        CartItem(
          product: product,
          quantity: 1,
        ),
      );
    } else {
      cart[index].quantity++;
    }

    notifyListeners();
  }

  void increase(int index) {
    cart[index].quantity++;

    notifyListeners();
  }

  void decrease(int index) {
    if (cart[index].quantity > 1) {
      cart[index].quantity--;
    } else {
      cart.removeAt(index);
    }

    notifyListeners();
  }

  void delete(int index) {
    cart.removeAt(index);

    notifyListeners();
  }

  void clearCart() {
    cart.clear();

    notifyListeners();
  }
}

void main() {
  runApp(
    const GroceryApp(),
  );
}

class GroceryApp extends StatefulWidget {
  const GroceryApp({
    super.key,
  });

  @override
  State<GroceryApp> createState() =>
      _GroceryAppState();
}

class _GroceryAppState
    extends State<GroceryApp> {
  final AppState appState = AppState();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Grocery App',

      theme: ThemeData(
        useMaterial3: true,

        scaffoldBackgroundColor:
        Colors.white,

        fontFamily: 'Roboto',
      ),

      home: WelcomeScreen(
        appState: appState,
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  final AppState appState;

  final int initialIndex;

  const MainScreen({
    super.key,
    required this.appState,
    this.initialIndex = 0,
  });

  @override
  State<MainScreen> createState() =>
      _MainScreenState();
}

class _MainScreenState
    extends State<MainScreen> {
  late int currentIndex;

  @override
  void initState() {
    super.initState();

    currentIndex =
        widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        appState: widget.appState,
      ),

      CategoriesScreen(
        appState: widget.appState,
      ),

      CartScreen(
        appState: widget.appState,
      ),

      OrdersScreen(
        appState: widget.appState,
      ),

      const FavoriteScreen(),

      ProfileScreen(
        appState: widget.appState,
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),

      floatingActionButton:
      FloatingActionButton(
        backgroundColor: orange,

        foregroundColor:
        Colors.white,

        elevation: 4,

        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
              const ChatScreen(),
            ),
          );
        },

        child: const Icon(
          Icons.smart_toy,
          size: 25,
        ),
      ),

      bottomNavigationBar:
      BottomNavigationBar(
        currentIndex: currentIndex,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        type:
        BottomNavigationBarType.fixed,

        backgroundColor:
        Colors.white,

        selectedItemColor:
        orange,

        unselectedItemColor:
        brown,

        selectedFontSize: 9,

        unselectedFontSize: 9,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home_rounded,
            ),
            label: 'Shop',
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.search_rounded,
            ),
            label: 'Explore',
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.shopping_cart_rounded,
            ),
            label: 'Cart',
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.receipt_long_rounded,
            ),
            label: 'Orders',
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.favorite_rounded,
            ),
            label: 'Favorite',
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.person_rounded,
            ),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}

class FavoriteScreen
    extends StatelessWidget {
  const FavoriteScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const SizedBox(
            height: 8,
          ),

          const Text(
            'Favorite',

            style: TextStyle(
              color: orange,
              fontSize: 22,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const Spacer(),

          const Icon(
            Icons.favorite_border,
            size: 70,
            color: brown,
          ),

          const SizedBox(
            height: 10,
          ),

          const Text(
            'No favorite products yet',

            style: TextStyle(
              color: brown,
              fontSize: 15,
            ),
          ),

          const Spacer(),
        ],
      ),
    );
  }
}