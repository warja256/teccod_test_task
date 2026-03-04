import 'package:flutter/material.dart';
import 'package:teccod_test_task/order_controller.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: CreateOrderWidget(controller: OrderController()),
    );
  }
}

class CreateOrderWidget extends StatefulWidget {
  const CreateOrderWidget({super.key, required this.controller});

  final OrderController controller;

  @override
  State<CreateOrderWidget> createState() => _CreateOrderWidgetState();
}

class _CreateOrderWidgetState extends State<CreateOrderWidget> {
  OrderState currentState = OrderInitial();

  @override
  void initState() {
    super.initState();
    widget.controller.onStateChanged = (state) {
      setState(() {
        currentState = state;
      });
    };
  }

  @override
  Widget build(BuildContext context) {
    Widget content;

    if (currentState is OrderInitial) {
      content = Text("Нажмите кнопку для создания заказа");
    } else if (currentState is OrderLoading) {
      content = CircularProgressIndicator();
    } else if (currentState is OrderSuccess) {
      final order = (currentState as OrderSuccess).order;
      content = Text(
        'Заказ создан id: ${order.orderId}, status: ${order.status}',
      );
    } else if (currentState is OrderError) {
      final error = (currentState as OrderError).message;
      content = Text('Ошибка: $error');
    } else {
      content = SizedBox.shrink();
    }

    return Scaffold(
      body: Column(
        children: [
          content,
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              widget.controller.submitOrder(1, 2);
            },
            child: Text('Создать заказ'),
          ),
        ],
      ),
    );
  }
}
