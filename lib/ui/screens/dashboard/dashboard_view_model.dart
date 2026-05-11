import 'package:flutter/material.dart';
import '../../../models/transaction.dart';
import '../../../models/card_model.dart';
import '../../../core/constants/colors.dart';

class BankProvider extends ChangeNotifier {
  double _balance = 3200.00;
  double get balance => _balance;

  bool _isBalanceVisible = true;
  bool get isBalanceVisible => _isBalanceVisible;

  final List<CardModel> _cards = [
    CardModel(
      type: "Debit Card",
      cardNumber: "4568",
      color: AppColors.accent,
      brand: "Mastercard",
    ),
    CardModel(
      type: "Credit card",
      cardNumber: "2478",
      color: AppColors.primary,
      brand: "Visa",
    ),
  ];
  List<CardModel> get cards => _cards;

  bool _allowTransactions = true;
  bool get allowTransactions => _allowTransactions;

  final List<Transaction> _transactions = [
    Transaction(
      title: "Starbucks Coffee",
      date: "09:00 AM",
      amount: -12.00,
      icon: Icons.coffee,
      iconBackgroundColor: const Color(0xFFE8F5E9),
    ),
    Transaction(
      title: "Dunkin' Donuts",
      date: "02:00 PM",
      amount: -44.80,
      icon: Icons.donut_large,
      iconBackgroundColor: const Color(0xFFFFF3E0),
    ),
    Transaction(
      title: "Amazon",
      date: "12:00 AM",
      amount: -123.00,
      icon: Icons.shopping_bag,
      iconBackgroundColor: const Color(0xFFE3F2FD),
    ),
    Transaction(
      title: "Pizza Hut",
      date: "07:00 PM",
      amount: -98.50,
      icon: Icons.local_pizza,
      iconBackgroundColor: const Color(0xFFFFEBEE),
    ),
  ];
  List<Transaction> get transactions => _transactions;

  void toggleBalanceVisibility() {
    _isBalanceVisible = !_isBalanceVisible;
    notifyListeners();
  }

  void toggleAllowTransactions() {
    _allowTransactions = !_allowTransactions;
    notifyListeners();
  }

  void addMoney(double amount) {
    _balance += amount;
    notifyListeners();
  }
}
