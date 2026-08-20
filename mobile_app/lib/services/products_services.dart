import 'package:flutter/material.dart';
import '../models/products_model.dart';
import 'api_services.dart';

class ProductsService extends ChangeNotifier{
  final ApiService apiServices = ApiService();

  List<ProductsModel> products = [];

  bool isLoading = false;

  Future<void> fetchProducts() async {
    isLoading = true;
    notifyListeners();

    try{
      final response = await apiServices.get("/fetchAllProducts");

      products = (response as List)
          .map((product) => ProductsModel.fromJson(product))
          .toList();

    }catch(e){
      print("Error fetching products: $e");
    }finally{
      isLoading = false;
      notifyListeners();
    }
  }
  Future<void> fetchProductsPerCategory(int id) async {
    isLoading = true;
    notifyListeners();

    try{
      final response = await apiServices.get("/fetchProductsPerCategory/$id");

      products = (response as List)
          .map((product) => ProductsModel.fromJson(product))
          .toList();

    }catch(e){
      print("Error fetching products: $e");
    }finally{
      isLoading = false;
      notifyListeners();
    }
  }
}