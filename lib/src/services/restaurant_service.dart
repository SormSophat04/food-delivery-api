import 'package:food_delivery_supabase/models/restaurant.dart';
import 'package:food_delivery_supabase/src/repositories/restaurant_repository.dart';
import 'package:food_delivery_supabase/src/supabase_service.dart';

// ignore: public_member_api_docs
class RestaurantService implements RestaurantRepository {
  final _client = SupabaseService.client;

  @override
  Future<List<RestaurantModel>> getAllRestaurants() async {
    try {
      final response = await _client.from('restaurants').select();

      final data = response;
      return data
          .map(RestaurantModel.fromJson,)
          .toList();
    } catch (e) {
      print(e);
      return [];
    }
  }

  @override
  Future<RestaurantModel?> getRestaurantById(int id) async {
    try {
      final response =
          await _client.from('restaurants').select().eq('id', id).maybeSingle();

      if (response == null) {
        return null;
      }

      return RestaurantModel.fromJson(response);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> createRestaurant(RestaurantModel restaurant) async {
    await _client.from('restaurants').insert(restaurant.toJson());
  }

  @override
  Future<void> updateRestaurant(RestaurantModel restaurant) async {
    await _client
        .from('restaurants')
        .update(restaurant.toJson())
        .eq('id', restaurant.id);
  }

  @override
  Future<void> deleteRestaurant(int id) async {
    await _client.from('restaurants').delete().eq('id', id);
  }
}
