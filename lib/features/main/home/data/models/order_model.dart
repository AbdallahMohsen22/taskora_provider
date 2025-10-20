class OrderModel {
  const OrderModel({
    required this.customerName,
    required this.phone,
    required this.address,
    required this.distance,
    required this.price,
    required this.time,
  });
  final String customerName;
  final String phone;
  final String address;
  final double distance;
  final double price;
  final String time;
}
