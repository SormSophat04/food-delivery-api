import '../../models/food.dart';

abstract class FoodRepository {
  Future<List<FoodModel>> getAllFoods();
  Future<FoodModel?> getFoodById(int id);
  Future<List<FoodModel>> getFoodsByRestaurant(int restaurantId);
  Future<void> createFood(FoodModel food);
  Future<void> updateFood(FoodModel food);
  Future<void> deleteFood(int id);
}
