class OrderModel {
  final int orderId;
  final String status;
  final String? paymentUrl;

  OrderModel({required this.orderId, required this.status, this.paymentUrl});

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      orderId: json['order_id'],
      status: json['status'],
      paymentUrl: json['payment_url'],
    );
  }
}
