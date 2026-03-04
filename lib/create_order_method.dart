import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:teccod_test_task/api_exception.dart';
import 'package:teccod_test_task/order_model.dart';

Future<OrderModel> createOrder({
  required int userId,
  required int serviceId,
}) async {
  try {
    final response = await http
        .post(
          Uri.parse('https://base-url.com/api/orders'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'userId': userId, 'serviceId': serviceId}),
        )
        .timeout(Duration(seconds: 10));
    final data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      return OrderModel.fromJson(data);
    } else {
      throw ApiException(
        message: data['message'],
        statusCode: response.statusCode,
      );
    }
  } on SocketException {
    throw ApiException(message: 'No internet connection');
  } on TimeoutException {
    throw ApiException(message: 'Request timeout');
  } catch (e) {
    throw ApiException(message: e.toString());
  }
}
