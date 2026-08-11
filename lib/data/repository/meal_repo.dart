
import 'package:control_month_6_01/data/model/meal_model.dart';
import 'package:dio/dio.dart';

class MealRepo {
final Dio dio = Dio();
Future<List<MealModel>> getMeals() async {
  final response = await dio.get( 'https://www.themealdb.com/api/json/v1/1/search.php?f=a');
  final List meals = response.data['meals'];

  return meals.map((e) => MealModel.fromJson(e)).toList();
}
}