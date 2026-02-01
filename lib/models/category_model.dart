import 'package:flutter/material.dart';

class CategoryModel {
  final String name;
  final String iconPath;
  final Color color;

  CategoryModel({
    required this.name,
    required this.color,
    required this.iconPath,
  });

  static List<CategoryModel> getCategories() {
    List<CategoryModel> categories = [];
    categories.add(
      CategoryModel(
        name: "Breakfast",
        color: Colors.blue,
        iconPath: "assets/pancake-svgrepo-com.svg",
      ),
    );
    categories.add(
      CategoryModel(
        name: "Lunch",
        color: Colors.orange,
        iconPath: "assets/hamburger-svgrepo-com.svg",
      ),
    );
    categories.add(
      CategoryModel(
        name: "Snacks",
        color: Colors.purple,
        iconPath: "assets/cocktail-svgrepo-com.svg",
      ),
    );
    categories.add(
      CategoryModel(
        name: "Dinner",
        color: Colors.red,
        iconPath: "assets/thanksgiving-svgrepo-com.svg",
      ),
    );
    return categories;
  }
}
