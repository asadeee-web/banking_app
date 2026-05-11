import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../dashboard/dashboard_view_model.dart';
import '../../widgets/transaction_item.dart';
import '../../../core/constants/colors.dart';

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bank = context.watch<BankProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Transactions",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                _buildFilterChip("Period", hasArrow: true),
                const SizedBox(width: 8),
                _buildFilterChip("Debit card •••• 4568", isSelected: true, hasClose: true),
                const SizedBox(width: 8),
                _buildFilterChip("Sum", hasArrow: true),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _buildDateHeader("October 17, Thu", "- \$278.30"),
                ...bank.transactions.map((t) => TransactionItem(transaction: t)).toList(),
                // Adding more mock transactions for demonstration
                _buildDateHeader("October 16, Wed", "- \$126.40"),
                TransactionItem(
                  transaction: bank.transactions[0], // Reuse mock
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, {bool isSelected = false, bool hasArrow = false, bool hasClose = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.lightGrey),
      ),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : AppColors.primary,
            ),
          ),
          if (hasArrow) ...[
            const SizedBox(width: 4),
            Icon(Icons.keyboard_arrow_down, size: 14, color: isSelected ? Colors.white : AppColors.primary),
          ],
          if (hasClose) ...[
            const SizedBox(width: 4),
            Icon(Icons.close, size: 14, color: isSelected ? Colors.white : AppColors.primary),
          ],
        ],
      ),
    );
  }

  Widget _buildDateHeader(String date, String total) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            date,
            style: TextStyle(color: AppColors.grey, fontSize: 13, fontWeight: FontWeight.bold),
          ),
          Text(
            "Total  ",
            style: TextStyle(color: AppColors.grey, fontSize: 13),
          ),
          Text(
            total,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
