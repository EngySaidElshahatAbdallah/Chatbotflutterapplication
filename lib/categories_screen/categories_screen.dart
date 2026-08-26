import 'package:flutter/material.dart';

import '../main.dart';

class CategoriesScreen extends StatefulWidget {
  final AppState appState;

  const CategoriesScreen({
    super.key,
    required this.appState,
  });

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final searchController = TextEditingController();

  final categories = const [
    ['Fruits', 'assets/images/fruits.png'],
    ['Vegetables', 'assets/images/vegetables.png'],
    ['Meat', 'assets/images/Group.png'],
    ['Fish', 'assets/images/fish.png'],
    ['Sea food', 'assets/images/seafood.png'],
    ['Juice', 'assets/images/juice.png'],
    ['Egg & Milk', 'assets/images/egg_milk.png'],
    ['Ice cream', 'assets/images/ice_cream.png'],
    ['Cake', 'assets/images/cake.png'],
  ];

  @override
  Widget build(BuildContext context) {
    final search = searchController.text.toLowerCase();

    final filtered = categories.where((category) {
      return category[0].toLowerCase().contains(search);
    }).toList();

    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 8),

          const Text(
            'Categories',
            style: TextStyle(
              color: orange,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: TextField(
              controller: searchController,
              onChanged: (_) {
                setState(() {});
              },
              decoration: InputDecoration(
                hintText: 'Search',
                filled: true,
                fillColor: const Color(0xFFF3F3F3),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: BorderSide.none,
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  color: Color(0xFFAA8B73),
                ),
              ),
            ),
          ),

          const SizedBox(height: 25),

          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              itemCount: filtered.length,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: .78,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final item = filtered[index];

                return GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '${item[0]} selected',
                        ),
                      ),
                    );
                  },
                  child: Column(
                    children: [
                      SizedBox(
                        width: 84,
                        height: 84,
                        child: Image.asset(
                          item[1],
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item[0],
                        style: const TextStyle(
                          color: brown,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}