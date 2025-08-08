import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:recipe_detail/core/services/manager.dart';
import 'package:recipe_detail/data/models/recipes_model.dart';

class RecipesViewModel extends ChangeNotifier {
  RecipesViewModel() {
    fetchRecipes();
  }

  String? error;
  bool isLoading = true;
  List<RecipesModel> recipes = [];

  Future<void> fetchRecipes() async {
    try {
      isLoading = true;
      notifyListeners();

      final response = await request.get('recipes/community/list');
      if (response.statusCode != 200) {
        error = 'Failed to load recipes: ${response.statusMessage}';
      } else {
        error = null;
        List data = response.data;
        recipes = data.map((e) => RecipesModel.fromJson(e)).toList();
      }
    } catch (e) {
      error = 'Failed to load data: $e';
      print(error);
    }

    isLoading = false;
    notifyListeners();
  }
}