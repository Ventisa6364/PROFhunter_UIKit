import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class NavigationBottomMenu extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const NavigationBottomMenu({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    return ColoredBox(
      color: theme.palette.background,
      child: Container(
        margin: .fromLTRB(12.w, 0, 12.w, 12.h),
        padding: .all(8.r),
        decoration: BoxDecoration(
          color: theme.palette.block,
          borderRadius: .circular(28.r),
          border: .all(color: theme.palette.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(18),
              blurRadius: 12.r,
              offset: Offset(0, 8.h),
            ),
          ],
        ),
        child: Row(
          children: [
            _NavItem(
              icon: Icons.home_rounded,
              label: 'Главная',
              isActive: currentIndex == 0,
              onTap: () => onTap(0),
            ),
            _NavItem(
              icon: Icons.chat_bubble_rounded,
              label: 'Чаты',
              isActive: currentIndex == 1,
              onTap: () => onTap(1),
            ),
            _NavItem(
              icon: Icons.person_rounded,
              label: 'Профиль',
              isActive: currentIndex == 2,
              onTap: () => onTap(2),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: Duration(milliseconds: 220),
          curve: Curves.easeOut,
          padding: .symmetric(vertical: 8.h),
          decoration: BoxDecoration(
            color: isActive
                ? theme.palette.blue.withAlpha(0x1F)
                : Colors.transparent,
            borderRadius: .circular(22.r),
          ),
          child: Column(
            mainAxisSize: .min,
            children: [
              Icon(
                icon,
                size: 24.r,
                color: isActive
                    ? theme.palette.blue
                    : theme.palette.text.withAlpha(120),
              ),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                  color: isActive
                      ? theme.palette.blue
                      : theme.palette.text.withAlpha(120),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}