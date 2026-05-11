import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../dashboard/dashboard_view_model.dart';
import '../../../core/constants/colors.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bank = context.watch<BankProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          "Settings",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Card settings",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  _buildSettingSwitch(
                    icon: Icons.lock_outline,
                    title: "Allow transaction",
                    subtitle: "Transactions are allowed",
                    value: bank.allowTransactions,
                    onChanged: (val) => bank.toggleAllowTransactions(),
                  ),
                  const Divider(height: 1),
                  _buildSettingItem(Icons.visibility_outlined, "View your pin"),
                  const Divider(height: 1),
                  _buildSettingItem(Icons.dialpad_outlined, "Change your pin"),
                  const Divider(height: 1),
                  _buildSettingItem(
                    Icons.credit_card_outlined, 
                    "Replace your card",
                    subtitle: "Card was lost, stolen, or damaged",
                  ),
                  const Divider(height: 1),
                  _buildSettingItem(Icons.apple, "Add to Apple Pay"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem(IconData icon, String title, {String? subtitle}) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
      subtitle: subtitle != null ? Text(subtitle, style: TextStyle(color: AppColors.grey, fontSize: 12)) : null,
      trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.grey),
      onTap: () {},
    );
  }

  Widget _buildSettingSwitch({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
      subtitle: Text(subtitle, style: TextStyle(color: AppColors.grey, fontSize: 12)),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: AppColors.accent,
        activeTrackColor: AppColors.primary,
      ),
    );
  }
}
