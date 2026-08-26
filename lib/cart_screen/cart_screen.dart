import 'package:flutter/material.dart';

import '../main.dart';

class CartScreen extends StatefulWidget {
  final AppState appState;

  const CartScreen({
    super.key,
    required this.appState,
  });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    super.initState();
    widget.appState.addListener(refresh);
  }

  @override
  void dispose() {
    widget.appState.removeListener(refresh);
    super.dispose();
  }

  void refresh() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = widget.appState.cart;

    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 8),

          const Text(
            'Cart',
            style: TextStyle(
              color: orange,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          Expanded(
            child: cart.isEmpty
                ? const Center(
              child: Text(
                'Your cart is empty',
                style: TextStyle(
                  color: brown,
                  fontSize: 16,
                ),
              ),
            )
                : ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, index) {
                final item = cart[index];

                return Dismissible(
                  key: ValueKey(
                    '${item.product.name}_${index}_${item.quantity}',
                  ),

                  direction: DismissDirection.endToStart,

                  background: Container(
                    color: Colors.transparent,
                  ),

                  secondaryBackground: Container(
                    color: const Color(0xFFB5222A),
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(
                      right: 25,
                    ),
                    child: const Icon(
                      Icons.delete,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),

                  confirmDismiss: (direction) async {
                    widget.appState.delete(index);
                    return true;
                  },

                  child: CartItemWidget(
                    item: item,
                    onMinus: () {
                      widget.appState.decrease(index);
                    },
                    onPlus: () {
                      widget.appState.increase(index);
                    },
                  ),
                );
              },
            ),
          ),

          if (cart.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                14,
                8,
                14,
                14,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 44,
                child: ElevatedButton(
                  onPressed: () {
                    widget.appState.clearCart();

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Order placed successfully',
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orange,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Text(
                    'CheckOut',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class CartItemWidget extends StatelessWidget {
  final CartItem item;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  const CartItemWidget({
    super.key,
    required this.item,
    required this.onMinus,
    required this.onPlus,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 86,
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFE5E5E5),
          ),
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 90,
            height: 80,
            child: Image.asset(
              item.product.image,
              fit: BoxFit.contain,
            ),
          ),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.name,
                  style: const TextStyle(
                    color: brown,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    QuantityButton(
                      icon: Icons.remove,
                      onTap: onMinus,
                    ),

                    SizedBox(
                      width: 30,
                      child: Center(
                        child: Text(
                          '${item.quantity}',
                          style: const TextStyle(
                            color: brown,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),

                    QuantityButton(
                      icon: Icons.add,
                      onTap: onPlus,
                    ),
                  ],
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Text(
              '\$${item.product.price.toStringAsFixed(
                item.product.price % 1 == 0 ? 0 : 2,
              )} ${item.product.unit}',
              style: const TextStyle(
                color: brown,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const QuantityButton({
    super.key,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 22,
        height: 22,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: const Color(0xFFE0D9D3),
          ),
        ),
        child: Icon(
          icon,
          size: 15,
          color: brown,
        ),
      ),
    );
  }
}