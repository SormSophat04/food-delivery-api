import 'package:dart_frog/dart_frog.dart';
import 'package:food_delivery_supabase/src/services/cart_service.dart';
import 'package:food_delivery_supabase/src/services/delivery_service.dart';
import 'package:food_delivery_supabase/src/services/food_service.dart';
import 'package:food_delivery_supabase/src/services/order_service.dart';
import 'package:food_delivery_supabase/src/services/restaurant_service.dart';
import 'package:food_delivery_supabase/src/services/user_service.dart';

final _userService = UserService();
final _restaurantService = RestaurantService();
final _foodService = FoodService();
final _orderService = OrderService();
final _cartService = CartService();
final _deliveryService = DeliveryService();

Handler providerMiddleware(Handler handler) {
  return handler
      .use(provider<UserService>((_) => _userService))
      .use(provider<RestaurantService>((_) => _restaurantService))
      .use(provider<FoodService>((_) => _foodService))
      .use(provider<OrderService>((_) => _orderService))
      .use(provider<CartService>((_) => _cartService))
      .use(provider<DeliveryService>((_) => _deliveryService));
}
