import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBack;
  final VoidCallback? onBackTap;
  final IconData? actionIcon;
  final VoidCallback? onActionTap;

  const CustomAppBar({
    super.key,
    this.title = 'Title AppBar',
    this.showBack = false,
    this.onBackTap,
    this.actionIcon,
    this.onActionTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      centerTitle: true,
      elevation: 1,
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
      leading: showBack
          ? IconButton(
              onPressed: onBackTap ?? () => Navigator.pop(context),
              icon: const Icon(LucideIcons.chevron_left),
            )
          : IconButton(
              onPressed: () {},
              icon: const Icon(LucideIcons.menu),
            ),
      actions: [
        if (actionIcon != null)
          IconButton(
            onPressed: onActionTap,
            icon: Icon(actionIcon),
          ),
      ],
    );
  }
}
