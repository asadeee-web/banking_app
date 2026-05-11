import 'package:flutter/material.dart';

class Transaction {
  final String title;
  final String date;
  final double amount;
  final IconData icon;
  final Color iconBackgroundColor;

  Transaction({
    required this.title,
    required this.date,
    required this.amount,
    required this.icon,
    this.iconBackgroundColor = Colors.white,
  });
}
