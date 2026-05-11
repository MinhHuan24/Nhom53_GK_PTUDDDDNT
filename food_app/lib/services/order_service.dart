import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';

class OrderService {
  Future<bool> placeOrder(String email, double total, List<dynamic> items) async {
    final response = await http.post(
      Uri.parse('${ApiConfig.baseUrl}/api/Orders'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'userEmail': email,
        'totalAmount': total,
        'orderItems': items, // Danh sách món từ CartProvider
      }),
    );
    return response.statusCode == 200;
  }
}