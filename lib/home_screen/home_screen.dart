import 'package:flutter/material.dart';

import '../main.dart';

class HomeScreen extends StatelessWidget {
  final AppState appState;

  const HomeScreen({
    super.key,
    required this.appState,
  });

  static const products = [
    Product(
      name: 'Red Apple',
      image: 'assets/images/apple.png',
      price: 4.99,
      unit: 'kg',
    ),
    Product(
      name: 'Original Banana',
      image: 'assets/images/banana.png',
      price: 5.99,
      unit: 'kg',
    ),
    Product(
      name: 'Avocado Bowl',
      image: 'assets/images/avocado.png',
      price: 24,
      unit: 'st',
    ),
    Product(
      name: 'Salmon',
      image: 'assets/images/salmon.png',
      price: 50,
      unit: 'kg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(2),
                child: Image.asset(
                  'assets/images/banner.png',
                  width: double.infinity,
                  height: 115,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 12),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 5),
              child: Row(
                children: [
                  Text(
                    'Categories',
                    style: TextStyle(
                      color: brown,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacer(),
                  Text(
                    'See All',
                    style: TextStyle(
                      color: orange,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            SizedBox(
              height: 130,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  CategoryItem(
                    name: 'Fruits',
                    image: 'assets/images/fruits.png',
                  ),
                  CategoryItem(
                    name: 'Vegetables',
                    image: 'assets/images/vegetables.png',
                  ),
                  CategoryItem(
                    name: 'Meat',
                    image: 'assets/images/Group.png',
                  ),
                  CategoryItem(
                    name: 'Fish',
                    image: 'assets/images/fish.png',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 5),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 5),
              child: Row(
                children: [
                  Text(
                    'Popular Deals',
                    style: TextStyle(
                      color: brown,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacer(),
                  Text(
                    'See All',
                    style: TextStyle(
                      color: orange,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            SizedBox(
              height: 165,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];

                  return ProductCard(
                    product: product,
                    onAdd: () {
                      appState.addProduct(product);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          duration: const Duration(milliseconds: 700),
                          content: Text(
                            '${product.name} added to cart',
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}

class CategoryItem extends StatelessWidget {
  final String name;
  final String image;

  const CategoryItem({
    super.key,
    required this.name,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90,
      child: Column(
        children: [
          SizedBox(
            width: 82,
            height: 82,
            child: Image.asset(
              image,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            name,
            style: const TextStyle(
              color: brown,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onAdd;

  const ProductCard({
    super.key,
    required this.product,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 126,
      margin: const EdgeInsets.only(
        right: 9,
        bottom: 5,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.12),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Center(
                child: Image.asset(
                  product.image,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            Text(
              product.name,
              style: const TextStyle(
                color: brown,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Text(
              '1kg,price',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 10,
              ),
            ),

            Row(
              children: [
                Text(
                  '\$ ${product.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: orange,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Spacer(),

                GestureDetector(
                  onTap: onAdd,
                  child: Container(
                    width: 25,
                    height: 25,
                    decoration: const BoxDecoration(
                      color: Color(0xFF45A955),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}