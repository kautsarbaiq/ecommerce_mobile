import 'package:ecommerce_mobile/preference/icomoon_icons.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_mobile/screen/home/widget/item_combo.dart';
import 'package:ecommerce_mobile/screen/home/model/item_food_model.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key, required this.name});

  final String? name;

  final List<String> category = [
    'Hottest',
    'Popular',
    'New combo',
    'Top',
    'Most liked',
    'Recently added',
    'Newest Added',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 26.0, horizontal: 24.0),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(Icomoon.card, size: 24, color: Color(0xfffFA451)),
              Column(
                children: [
                  Icon(Icomoon.sort, size: 24, color: Color(0xfffFA451)),
                  SizedBox(width: 8),
                  Text(
                    'My Basket',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: 16),

          Text(
            'Hello $name, What fruit salad\ncombo do you want today?',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),

          SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: 'Search for fruit salad combo',
                    prefixIcon: Icon(Icomoon.search, color: Color(0xffBDBDBD)),
                  ),
                ),
              ),
              SizedBox(width: 8),
              Icon(Icomoon.search, size: 24, color: Color(0xfffFA451)),
            ],
          ),

          SizedBox(height: 35),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Recommended Combo',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [FoodItem(), FoodItem()],
              ),
            ],
          ),

          SizedBox(height: 60),
          SizedBox(
            height: 28,
            child: ListView.separated(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (BuildContext context, int index) {
                return Text(
                  (category[index]),
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                );
              },
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox(width: 26);
              },
              itemCount: category.length,
            ),
          ),
          SizedBox(height: 24),
          SizedBox(
            height: 200,
            child: ListView(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              children: [
                FoodItem(
                  title: 'kontol',
                  imagePath: ,
                ),
                SizedBox(width: 16),
                FoodItem(),
                SizedBox(width: 16),
                FoodItem(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FoodItem extends StatelessWidget {
  final String title;
  final String imagePath;
  final String price;

  const FoodItem({
    Key? key,
    required this.title,
    required this.imagePath,
    required this.price,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Color oren = Color(0xffFFA451); // warna sama seperti di HomeScreen

    return Container(
      decoration: BoxDecoration(
        color: Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF202020).withOpacity(0.2),
            spreadRadius: 0,
            blurRadius: 7,
            offset: Offset(0, 3),
          ),
        ],
      ),
      padding: EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(imagePath, width: 70, height: 70),
          SizedBox(height: 10),
          Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(price, style: TextStyle(color: oren)),
              Container(
                padding: EdgeInsets.all(6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: Color(0xFFFFF2E7),
                ),
                child: Icon(cusicon.plus, color: oren, size: 15),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
