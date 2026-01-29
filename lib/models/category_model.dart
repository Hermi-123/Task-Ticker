import 'package:flutter/material.dart';

class CategoryModel {
  final String id;
  final String name;
  final int colorValue;

  CategoryModel({
    required this.id,
    required this.name,
    required this.colorValue,
  });

  // Converts the integer back to a Color object for the UI
  Color get color => Color(colorValue);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'colorValue': colorValue,
    };
  }

  factory CategoryModel.fromMap(Map<String, dynamic> map) {
    return CategoryModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      // FIXED: Uses toARGB32() to resolve the deprecation warning
      colorValue: map['colorValue'] ?? Colors.blue.toARGB32(),
    );
  }
}
