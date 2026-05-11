import 'dart:convert';

import 'package:http/http.dart' as http;

class FoodService {
  // Thay đổi base URL cho đúng với backend của bạn
  final String baseUrl = 'http://10.0.2.2:5173/api'; 

  // Lấy toàn bộ món ăn
  Future<List<dynamic>> getFoods() async {
    final response = await http.get(Uri.parse('$baseUrl/foods'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    return [];
  }

  // MỚI: Lấy món ăn theo loại (Dùng cho FoodListScreen)
  Future<List<dynamic>> getFoodsByCategory(int categoryId) async {
    final response = await http.get(Uri.parse('$baseUrl/foods/category/$categoryId'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    return [];
  }
}