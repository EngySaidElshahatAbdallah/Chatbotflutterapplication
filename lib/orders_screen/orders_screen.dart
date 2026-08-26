import 'package:flutter/material.dart';

import '../main.dart';

class OrdersScreen extends StatefulWidget {
  final AppState appState;

  const OrdersScreen({
    super.key,
    required this.appState,
  });

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();

    tabController = TabController(
      length: 2,
      vsync: this,
    );
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 8),

          const Text(
            'Orders',
            style: TextStyle(
              color: orange,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          TabBar(
            controller: tabController,
            indicatorColor: orange,
            labelColor: orange,
            unselectedLabelColor: brown,
            indicatorSize: TabBarIndicatorSize.tab,
            tabs: const [
              Tab(
                text: 'Ongoing',
              ),
              Tab(
                text: 'History',
              ),
            ],
          ),

          Expanded(
            child: TabBarView(
              controller: tabController,
              children: const [
                OngoingOrders(),
                HistoryOrders(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OngoingOrders extends StatelessWidget {
  const OngoingOrders({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = [
      const OrderModel(
        orderNumber: 'Order #348',
        status: 'Preparing',
        date: 'Today',
        price: '\$320',
      ),
      const OrderModel(
        orderNumber: 'Order #349',
        status: 'On the way',
        date: 'Today',
        price: '\$180',
      ),
    ];

    return OrderList(
      orders: orders,
    );
  }
}

class HistoryOrders extends StatelessWidget {
  const HistoryOrders({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = [
      const OrderModel(
        orderNumber: 'Order #345',
        status: 'Delivered',
        date: 'October 26, 2014',
        price: '\$700',
      ),
      const OrderModel(
        orderNumber: 'Order #346',
        status: 'Cancelled',
        date: 'October 14, 2016',
        price: '\$452',
      ),
      const OrderModel(
        orderNumber: 'Order #347',
        status: 'Delivered',
        date: 'July 26, 2017',
        price: '\$281',
      ),
    ];

    return OrderList(
      orders: orders,
    );
  }
}

class OrderModel {
  final String orderNumber;
  final String status;
  final String date;
  final String price;

  const OrderModel({
    required this.orderNumber,
    required this.status,
    required this.date,
    required this.price,
  });
}

class OrderList extends StatelessWidget {
  final List<OrderModel> orders;

  const OrderList({
    super.key,
    required this.orders,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];

        final bool cancelled =
            order.status.toLowerCase() == 'cancelled';

        return InkWell(
          onTap: () {
            showModalBottomSheet(
              context: context,
              builder: (context) {
                return Padding(
                  padding: const EdgeInsets.all(25),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.orderNumber,
                        style: const TextStyle(
                          color: brown,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        'Status: ${order.status}',
                        style: const TextStyle(
                          color: brown,
                        ),
                      ),

                      Text(
                        'Date: ${order.date}',
                        style: const TextStyle(
                          color: brown,
                        ),
                      ),

                      Text(
                        'Total: ${order.price}',
                        style: const TextStyle(
                          color: brown,
                        ),
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                );
              },
            );
          },
          child: Container(
            height: 80,
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: Color(0xFFEAEAEA),
                ),
              ),
            ),
            child: Row(
              children: [
                const SizedBox(width: 12),

                Container(
                  width: 38,
                  height: 38,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFF741F),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.shopping_basket_outlined,
                    color: Colors.white,
                    size: 21,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.orderNumber,
                        style: const TextStyle(
                          color: brown,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        order.status,
                        style: TextStyle(
                          color: cancelled
                              ? const Color(0xFFB43C2C)
                              : const Color(0xFF70B63A),
                          fontSize: 11,
                        ),
                      ),

                      Text(
                        order.date,
                        style: const TextStyle(
                          color: brown,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: Text(
                    order.price,
                    style: const TextStyle(
                      color: orange,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}