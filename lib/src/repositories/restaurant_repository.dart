import 'package:food_delivery_supabase/models/restaurant.dart';

abstract class RestaurantRepository {
  Future<List<RestaurantModel>> getAllRestaurants();
  Future<RestaurantModel?> getRestaurantById(int id);
  Future<void> createRestaurant(RestaurantModel restaurant);
  Future<void> updateRestaurant(RestaurantModel restaurant);
  Future<void> deleteRestaurant(int id);
}
