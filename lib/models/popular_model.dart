import 'package:flutter/material.dart';

class PopularModel {
  final String name;
  final String iconPath;
  final String calories;
  final Color color;
  final bool isViewed;
  final String times;
  final String difficulty;

  PopularModel({
    required this.name,
    required this.iconPath,
    required this.calories,
    required this.isViewed,
    required this.color,
    required this.times,
    required this.difficulty,
  });

  static List<PopularModel> getPopularMenus() {
    List<PopularModel> popularMenus = [];
    popularMenus.add(
      PopularModel(
        name: "Cheese",
        iconPath: "assets/cheese-svgrepo-com.svg",
        calories: "350 kcal",
        color: Colors.orangeAccent.shade100,
        isViewed: false,
        times: "30 mins",
        difficulty: "Medium",
      ),
    );
    popularMenus.add(
      PopularModel(
        name: "Cupcake",
        iconPath: "assets/cupcake-svgrepo-com.svg",
        calories: "250 kcal",
        color: Colors.pinkAccent.shade100,
        isViewed: false,
        times: "30 mins",
        difficulty: "Medium",
      ),
    );popularMenus.add(
      PopularModel(
        name: "Pizza",
        iconPath: "assets/pizza-svgrepo-com.svg",
        calories: "350 kcal",
        color: Colors.orangeAccent.shade100,
        isViewed: false,
        times: "30 mins",
        difficulty: "Medium",
      ),
    );
    popularMenus.add(
      PopularModel(
        name: "Porridge",
        iconPath: "assets/porridge-svgrepo-com.svg",
        calories: "250 kcal",
        color: Colors.brown.shade100,
        isViewed: false,
        times: "30 mins",
        difficulty: "Medium",
      ),
    );
    popularMenus.add(
      PopularModel(
        name: "Pretzel",
        iconPath: "assets/pretzel-svgrepo-com.svg",
        calories: "250 kcal",
        color: Colors.brown.shade200,
        isViewed: false,
        times: "30 mins",
        difficulty: "Medium",
      ),
    );
    return popularMenus;
  }
}