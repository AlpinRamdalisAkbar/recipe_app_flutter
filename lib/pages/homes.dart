import 'package:recipe_app/models/popular_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../models/category_model.dart';
import '../models/diet_menu_model.dart';

class Homes extends StatelessWidget {
  Homes({super.key});

  final List<CategoryModel> categories = [];
  final List<DietMenuModel> dietMenus = [];
  final List<PopularModel> popularMenus = [];

  void _getCategories() {
    categories.clear();
    categories.addAll(CategoryModel.getCategories());
  }

  void _getDietMenus() {
    dietMenus.clear();
    dietMenus.addAll(DietMenuModel.getDietMenus());
  }

  void _getPopularMenus() {
    popularMenus.clear();
    popularMenus.addAll(PopularModel.getPopularMenus());
  }

  void _getInnitialData() {
    _getCategories();
    _getDietMenus();
    _getPopularMenus();
  }

  @override
  Widget build(BuildContext context) {
    _getInnitialData();
    return Scaffold(
      appBar: appBar(),
      backgroundColor: Colors.white,
      body: ListView(
        children: [
          _buildSearchBar(),
          SizedBox(height: 40),
          _categories(),
          SizedBox(height: 40),
          _dietMenu(),
          SizedBox(height: 40),
          _populerMenu(),
          SizedBox(height: 16),
        ],
      ),
    );
  }

  AppBar appBar() {
    return AppBar(
      title: Text(
        'Recipes',
        style: TextStyle(
          color: Colors.black,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: true,
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        padding: EdgeInsets.only(left: 16),
        icon: Icon(Icons.arrow_back_ios, color: Colors.black),
        onPressed: () {
          // Navigator.pop(context);
        },
      ),
      actions: [
        IconButton(
          padding: EdgeInsets.only(right: 16),
          icon: Icon(Icons.more_horiz_rounded, color: Colors.black),
          onPressed: () {
            // Action for notification button
          },
        ),
      ],
    );
  }

  Container _buildSearchBar() {
    return Container(
      margin: EdgeInsets.only(top: 16, left: 16, right: 16),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Color(0xff1D1617).withOpacity(0.11),
            spreadRadius: 0.0,
            blurRadius: 40,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search...',
          hintStyle: TextStyle(color: Colors.black),
          prefixIcon: Icon(Icons.search_outlined),
          suffixIcon: Icon(Icons.filter_list),
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 15),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(15)),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Column _categories() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: Text(
            'Categories',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(height: 16),
        Container(
          height: 150,
          padding: EdgeInsets.only(left: 16, right: 16),
          color: Colors.white,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (context, index) => SizedBox(width: 16),
            itemBuilder: (context, index) {
              return Container(
                width: 115,
                decoration: BoxDecoration(
                  color: categories[index].color.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(10),
                        child: SvgPicture.asset(categories[index].iconPath),
                      ),
                    ),
                    Text(
                      categories[index].name,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Column _dietMenu() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: Text(
            'Recomended menu \nfor diet',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(height: 16),
        Container(
          height: 240,
          padding: EdgeInsets.only(left: 16, right: 16),
          color: Colors.white,
          child: ListView.separated(
            itemBuilder: (context, index) {
              return Container(
                width: 200,
                decoration: BoxDecoration(
                  color: dietMenus[index].color.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SvgPicture.asset(dietMenus[index].iconPath, height: 120),
                    Text(
                      dietMenus[index].name,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      dietMenus[index].calories,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    Container(
                      height: 45,
                      width: 130,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color.fromARGB(255, 159, 225, 255),
                            const Color.fromARGB(255, 217, 161, 255),
                          ],
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(30)),
                      ),
                      child: Center(
                        child: Text(
                          dietMenus[index].isViewed ? 'Viewed' : 'View Recipe',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) => SizedBox(width: 24),
            itemCount: dietMenus.length,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.only(left: 16, right: 16),
          ),
        ),
      ],
    );
  }

  Column _populerMenu() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 16.0),
          child: Text(
            'Popular',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(height: 15),
        ListView.separated(
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return Container(
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 0,
                    blurRadius: 40,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SvgPicture.asset(
                      popularMenus[index].iconPath,
                      height: 50,
                      width: 50,
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0),
                          child: Text(
                            popularMenus[index].name,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0, top: 8),
                          child: Text(
                            '${popularMenus[index].times} | ${popularMenus[index].difficulty} | ${popularMenus[index].calories}',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.arrow_forward_ios, color: Colors.grey),
                      alignment: Alignment.centerRight,
                      padding: EdgeInsets.only(left: 60),
                    ),
                  ],
                ),
              ),
            );
          },
          padding: EdgeInsets.only(left: 16, right: 16),
          separatorBuilder: (context, index) => SizedBox(height: 25),
          itemCount: popularMenus.length,
        ),
      ],
    );
  }
}
