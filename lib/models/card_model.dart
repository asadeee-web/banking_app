import 'package:flutter/material.dart';

class CardModel {
  final String type;
  final String cardNumber;
  final Color color;
  final String brand; // Visa, Mastercard, etc.

  CardModel({
    required this.type,
    required this.cardNumber,
    required this.color,
    required this.brand,
  });
}
