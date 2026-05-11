import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Simulated Map Background
          Positioned.fill(
            child: Container(
              color: const Color(0xFFE5E5E5),
              child: Center(
                child: Icon(
                  Icons.map,
                  size: 200,
                  color: Colors.white.withOpacity(0.5),
                ),
              ),
            ),
          ),
          // Pins (Simulated)
          _buildPin(top: 200, left: 100, icon: Icons.shopping_bag, color: Colors.green),
          _buildPin(top: 250, left: 200, icon: Icons.local_cafe, color: Colors.orange),
          _buildPin(top: 350, left: 150, label: "ATM"),
          _buildPin(top: 400, left: 250, label: "ATM"),
          
          // Top Filters
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  _buildFilterChip("Filters", Icons.tune, hasArrow: true),
                  const SizedBox(width: 8),
                  _buildFilterChip("Reward&ATM", null, isSelected: true, hasClose: true),
                  const SizedBox(width: 8),
                  _buildFilterChip("Open now", null, hasClose: true),
                ],
              ),
            ),
          ),

          // Bottom Info Card
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Whole Food Market",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          "Cashback",
                          style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "450 Rhode Island Street,\nSan Francisco",
                        style: TextStyle(color: AppColors.grey, fontSize: 13),
                      ),
                      Text(
                        "1.6 mi",
                        style: TextStyle(color: AppColors.grey, fontSize: 13),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Text(
                        "Open",
                        style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                      Text(
                        " Closes at 10:00 PM",
                        style: TextStyle(color: AppColors.grey, fontSize: 13),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text("View details"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, IconData? icon, {bool isSelected = false, bool hasArrow = false, bool hasClose = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.lightGrey),
      ),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16, color: isSelected ? Colors.white : AppColors.primary),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : AppColors.primary,
            ),
          ),
          if (hasArrow) ...[
            const SizedBox(width: 4),
            Icon(Icons.keyboard_arrow_down, size: 16, color: isSelected ? Colors.white : AppColors.primary),
          ],
          if (hasClose) ...[
            const SizedBox(width: 4),
            Icon(Icons.close, size: 16, color: isSelected ? Colors.white : AppColors.primary),
          ],
        ],
      ),
    );
  }

  Widget _buildPin({required double top, required double left, IconData? icon, Color? color, String? label}) {
    return Positioned(
      top: top,
      left: left,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: label != null ? AppColors.primary : Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 4),
              ],
            ),
            child: label != null 
              ? Text(label, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))
              : Icon(icon, size: 16, color: color),
          ),
          Container(
            width: 2,
            height: 10,
            color: label != null ? AppColors.primary : Colors.white,
          ),
        ],
      ),
    );
  }
}
