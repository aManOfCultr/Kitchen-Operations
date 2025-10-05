enum Status {
  preparing,
  prepared,
  cancelled,
}

class OrderModel {
  const OrderModel({
    required this.orderId,
    required this.room,
    required this.status,
    required this.time,
  });

  final String orderId;
  final String room;
  final Status status;
  final DateTime time;
}
