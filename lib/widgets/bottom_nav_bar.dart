import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final VoidCallback? onHomePressed;
  final VoidCallback? onSetorPressed;
  final VoidCallback? onRedeemPressed;
  final VoidCallback? onHistoryPressed;

  const BottomNavBar({
    super.key,
    this.selectedIndex = 0,
    this.onHomePressed,
    this.onSetorPressed,
    this.onRedeemPressed,
    this.onHistoryPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(
            Icons.home,
            selectedIndex == 0,
            onHomePressed,
          ),
          _buildNavItem(
            Icons.delete_outline,
            selectedIndex == 1,
            onSetorPressed,
          ),
          _buildNavItem(
            Icons.attach_money,
            selectedIndex == 2,
            onRedeemPressed,
          ),
          _buildNavItem(
            Icons.history,
            selectedIndex == 3,
            onHistoryPressed,
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    IconData icon,
    bool isSelected,
    VoidCallback? onPressed,
  ) {
    return GestureDetector(
      onTap: onPressed,
      child: Icon(
        icon,
        size: 28,
        color: isSelected ? Colors.black : Colors.black54,
      ),
    );
  }
}
