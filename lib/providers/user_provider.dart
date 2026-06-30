import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../models/user_model.dart';

class UserProvider extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;
  List<UserModel> users = [];



  String _name = "Praveen";
  int _age = 25;

  String get name => _name;
  int get age => _age;

  void updateName(String newName) {
    _name = newName;
    notifyListeners();
  }

  void updateAge() {
    _age++;
    notifyListeners();
  }

  Future<void> fetchUsers() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final url = Uri.parse("https://jsonplaceholder.typicode.com/users");

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);

        users = data.map((json) {
          return UserModel.fromJson(json);
        }).toList();
      } else {
        errorMessage = "Failed to load users";
      }
    } catch (e) {
      errorMessage = "Something went wrong: $e";
    }

    isLoading = false;
    notifyListeners();
  }
}