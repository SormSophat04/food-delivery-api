import '../../models/food.dart';
import '../repositories/food_repository.dart';
import '../supabase_service.dart';

class FoodService implements FoodRepository {
  final _client = SupabaseService.client;

  @override
  Future<List<FoodModel>> getAllFoods() async {
    try {
      final response = await _client.from('foods').select();
      final data = response as List<dynamic>;
      return data
          .map((json) => FoodModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<FoodModel?> getFoodById(int id) async {
    try {
      final response =
          await _client.from('foods').select().eq('id', id).single();
      return FoodModel.fromJson(response);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<FoodModel>> getFoodsByRestaurant(int restaurantId) async {
    try {
      final response = await _client
          .from('foods')
          .select()
          .eq('restaurant_id', restaurantId);
      final data = response as List<dynamic>;
      return data
          .map((json) => FoodModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> createFood(FoodModel food) async {
    await _client.from('foods').insert(food.toJson());
  }

  @override
  Future<void> updateFood(FoodModel food) async {
    await _client.from('foods').update(food.toJson()).eq('id', food.id);
  }

  @override
  Future<void> deleteFood(int id) async {
    await _client.from('foods').delete().eq('id', id);
  }
}
