import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/cart_provider.dart';
import 'providers/food_provider.dart'; // Đảm bảo bạn có file này để quản lý danh sách món ăn
import 'screens/home_screen.dart';
import 'screens/login_screen.dart'; // Thêm màn hình đăng nhập
import 'screens/register_screen.dart'; // Thêm màn hình đăng ký
import 'screens/cart_screen.dart'; // Thêm màn hình giỏ hàng

void main() {
  runApp(
    MultiProvider(
      providers: [
        // Quản lý dữ liệu món ăn và danh mục từ API
        ChangeNotifierProvider(
          create: (_) => FoodProvider(),
        ),
        // Quản lý giỏ hàng (thêm/xóa món, tính tổng tiền)
        ChangeNotifierProvider(
          create: (_) => CartProvider(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Restaurant App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      // Màn hình đầu tiên hiện ra sẽ là Đăng nhập
      initialRoute: '/login', 
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/home': (context) => const HomeScreen(),
        '/cart': (context) => const CartScreen(),
      },
    );
  }
}