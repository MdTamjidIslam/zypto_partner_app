class OrderModel {
  final String id;
  final String customer;
  final double total;
  final String status; // ongoing / completed / pending
  final String time;

  OrderModel({
    required this.id,
    required this.customer,
    required this.total,
    required this.status,
    required this.time,
  });
}
