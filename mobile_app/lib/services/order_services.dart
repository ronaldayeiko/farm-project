//service
import 'package:flutter/material.dart';
import '../services/api_services.dart';
import '../services/auth_services.dart';

class OrdersService extends ChangeNotifier {
  final ApiService apiService = ApiService();
  final AuthService authService = AuthService.instance;

  List<OrdersModel> orders = [];

  bool isLoading = false;

  Future<void> fetchOrders(int userId, String token) async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await apiService.get("/fetchOrderPerUser/$userId", token: token);

      orders = (response as List)
          .map((order) => OrdersModel.fromJson(order))
          .toList();
    } catch (e) {
      debugPrint("Error fetching Orders: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addOrder(Map<String, dynamic> data, String? token) async {
    isLoading = true;
    notifyListeners();

    try {
      await apiService.post("/saveNewOrder", data, token: token);
      return true;
    } catch (e) {
      debugPrint("Error creating new order: $e");
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}

//model
class OrdersModel {
  final int id;
  final int productId;
  final String productName;
  final int quantity;
  final int orderStatus;
  final double price;
  final String image;
  final DateTime createdAt;

  OrdersModel({
    required this.productId,
    required this.quantity,
    required this.id,
    required this.productName,
    required this.price,
    required this.image,
    this.orderStatus = 1,
    required this.createdAt,
  });

  factory OrdersModel.fromJson(Map<String, dynamic> json) {
    return OrdersModel(
      productId: json['product_id'] ?? 0,
      quantity: json['quantity'] ?? 0,
      orderStatus: json['order_status'] ?? 1, // check your backend's actual key name
      id: json['id'],
      productName: json['product']['name'],
      price: (json['product']['price'] as num).toDouble(),
      image: json['product']['image'] ?? "",
      createdAt: DateTime.parse(json["created_at"]),
    );
  }
}