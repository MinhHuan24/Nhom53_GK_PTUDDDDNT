import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/food_service.dart';
import '../providers/cart_provider.dart';
import 'package:food_app/models/food_model.dart'; 

class FoodListScreen extends StatefulWidget {
  final int categoryId;
  final String categoryName;

  const FoodListScreen({super.key, required this.categoryId, required this.categoryName});

  @override
  State<FoodListScreen> createState() => _FoodListScreenState();
}

class _FoodListScreenState extends State<FoodListScreen> {
  List<dynamic> foods = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadFoods();
  }

  Future<void> loadFoods() async {
    try {
      final data = await FoodService().getFoodsByCategory(widget.categoryId);
      if (mounted) {
        setState(() {
          foods = data;
          isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("Lỗi khi tải món ăn: $e");
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    // listen: false vì chúng ta chỉ gọi hàm hành động, không cần rebuild khi giỏ hàng thay đổi ở đây
    final cart = Provider.of<CartProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          widget.categoryName, 
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.orange))
          : foods.isEmpty
              ? const Center(child: Text("Không có món ăn nào trong danh mục này."))
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  itemCount: foods.length,
                  itemBuilder: (context, index) {
                    final foodObj = FoodModel.fromJson(foods[index]); 

                    return Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08), 
                            blurRadius: 10, 
                            offset: const Offset(0, 4)
                          )
                        ],
                      ),
                      child: Row(
                        children: [
                          // Phần thông tin món ăn bên trái
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "FAST FOOD", 
                                  style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 12)
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  foodObj.name, 
                                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
                                ),
                                const Text(
                                  "Chất lượng hảo hạng", 
                                  style: TextStyle(color: Colors.grey, fontSize: 12)
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  "\$ ${foodObj.price.toStringAsFixed(2)}", 
                                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)
                                ),
                                const SizedBox(height: 12),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.orange,
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                    padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                                  ),
                                  onPressed: () {
                                    // Thêm vào giỏ hàng thông qua Provider
                                    cart.addToCart(foodObj);
                                    
                                    // Hiển thị thông báo nhỏ
                                    ScaffoldMessenger.of(context).clearSnackBars();
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text("Đã thêm ${foodObj.name} vào giỏ!"), 
                                        duration: const Duration(milliseconds: 800),
                                        backgroundColor: Colors.orange,
                                        behavior: SnackBarBehavior.floating,
                                      ),
                                    );
                                  },
                                  child: const Text(
                                    "Thêm vào giỏ hàng", 
                                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 15),
                          // Phần hình ảnh bên phải
                          ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: foodObj.imageUrl.isNotEmpty 
                              ? Image.asset(
                                  foodObj.imageUrl, 
                                  width: 110, 
                                  height: 110, 
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => Container(
                                    width: 110, 
                                    height: 110, 
                                    color: Colors.grey[100], 
                                    child: const Icon(Icons.fastfood, color: Colors.grey)
                                  ),
                                )
                              : Container(
                                  width: 110, 
                                  height: 110, 
                                  color: Colors.grey[100], 
                                  child: const Icon(Icons.fastfood, color: Colors.grey)
                                ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
    );
  }
}