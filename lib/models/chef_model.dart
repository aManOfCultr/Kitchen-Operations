import 'package:kitchenoperations/models/order_model.dart';

class ChefModel {
  const ChefModel(
      {required this.id,
      required this.name,
      required this.title,
      this.assingnedOrders,
      required this.shiftTime});

  final String id;
  final String name;
  final String title;
  final List<OrderModel>? assingnedOrders;
  final String shiftTime;
}
