import 'package:flutter/material.dart';

class FoodProvider extends ChangeNotifier {
  List foods = [];

  void setFoods(List data) {
    foods = data;

    notifyListeners();
  }
}