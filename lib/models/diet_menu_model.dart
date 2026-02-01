import 'package:flutter/material.dart';

class DietMenuModel {
  final String name;
  final String iconPath;
  final String calories;
  final Color color;
  final bool isViewed;

  DietMenuModel({
    required this.name,
    required this.iconPath,
    required this.calories,
    required this.isViewed,
    required this.color,
  });

  static List<DietMenuModel> getDietMenus() {
    List<DietMenuModel> dietMenus = [];
    dietMenus.add(
      DietMenuModel(
        name: "Pancakes",
        iconPath: "assets/pancake-svgrepo-com.svg",
        calories: "250 kcal",
        color: Colors.lightBlueAccent.shade200,
        isViewed: false,
      ),
    );
    dietMenus.add(
      DietMenuModel(
        name: "Vegan Burger",
        iconPath: "assets/hamburger-svgrepo-com.svg",
        calories: "400 kcal",
        color: Colors.greenAccent.shade200,
        isViewed: true,
      ),
    );
    dietMenus.add(
      DietMenuModel(
        name: "Porridge",
        iconPath: "assets/porridge-svgrepo-com.svg",
        calories: "250 kcal",
        color: Colors.brown.shade100,
        isViewed: false,
      ),
    );
    return dietMenus;
  }
}