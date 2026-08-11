import 'package:flutter/material.dart';

import 'data/model/meal_model.dart';
import 'data/repository/meal_repo.dart';


class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final MealRepo repository = MealRepo();

  List<MealModel> meals = [];

  @override
  void initState() {
    super.initState();
    getMeals();
  }

  Future<void> getMeals() async {
    final result = await repository.getMeals();

    setState(() {
      meals = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MealHub'),
      ),
      body: ListView.builder(
        itemCount: meals.length,
        itemBuilder: (context, index) {
          final meal = meals[index];

          return ListTile(
            leading: Image.network(
              meal.strMealThumb,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
            title: Text(meal.strMeal),
          );
        },
      ),
    );
  }
}