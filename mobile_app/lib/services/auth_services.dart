import 'package:flutter/material.dart';
import '../models/products_model.dart';
import 'api_services.dart';


class AuthService extends ChangeNotifier {
  AuthService._internal();
  static final AuthService instance = AuthService._internal();

  UserModel? currentUser;
  String? _token;

  String? get token => _token;
  UserModel? get user => currentUser;
  bool get isLoggedIn => _token != null;
  UserModel? get loggedInUser => currentUser;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  final ApiService apiService = ApiService();

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await apiService.post(
        '/login',
        {'email': email, 'password': password},
      );

      if (response != null && response['token'] != null) {
        _token = response['token'];
        currentUser = UserModel.fromJson(response['user']);
        return true;
      }
      return false;
    } catch (e) {
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> register(Map<String, dynamic> data) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await apiService.post('/register', data);

      if (response != null && response['token'] != null) {
        _token = response['token'];
        currentUser = UserModel.fromJson(response['user']);
        return true;
      }
      return false;
    } catch (e) {
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void logout() {
    currentUser = null;
    _token = null;
    notifyListeners();
  }
}

class UserModel{
  final int id;
  final String lastName;
  final String firstName;
  final String email;
  final String password;
  final String phone;
  final String location;
  final String address;

    const UserModel({
    required this.id,
    required this.lastName,
    required this.firstName,
    required this.email,
    required this.password,
    required this.phone,
    required this.location,
    required this.address,
  });
  
  
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["id"],
      firstName: json["firstname"]?? "",
      lastName: json["lastname"] ?? "",
      email: json["email"] ?? "",
      password: "",
      phone: json["phone"] ?? "",
      location: json["location"] ?? "",
      address: json["address"] ?? "",
    );
  }
}