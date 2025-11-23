import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/constants/app_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? subtitle;
  final List<Widget>? actions;
  final Widget? leading;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final bool animated;
  final Color? backgroundColor;
  final bool showGradient;

  const CustomAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.actions,
    this.leading,
    this.showBackButton = false,
    this.onBackPressed,
    this.animated = true,
    this.backgroundColor,
    this.showGradient = false,
  });

  @override
  Size get preferredSize => Size.fromHeight(subtitle != null ? 80 : 65);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: showGradient ? AppColors.primaryGradient : null,
        color: showGradient ? null : (backgroundColor ?? Colors.transparent),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowLight,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20,
            vertical: subtitle != null ? 8 : 12,
          ),
          child: Row(
            children: [
              // Leading / Back button
              if (showBackButton || leading != null)
                _buildLeading(context),
              
              // Title and subtitle
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: showGradient ? Colors.white : AppColors.textPrimary,
                          height: 1.2,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ).animate(
                        autoPlay: animated,
                      ).fadeIn(
                        duration: 400.ms,
                        delay: 100.ms,
                      ).slideX(
                        begin: -0.2,
                        duration: 400.ms,
                        delay: 100.ms,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        style: TextStyle(
                          fontSize: 11,
                          color: showGradient 
                              ? Colors.white.withOpacity(0.9)
                              : AppColors.textSecondary,
                          height: 1.2,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ).animate(
                        autoPlay: animated,
                      ).fadeIn(
                        duration: 400.ms,
                        delay: 200.ms,
                      ).slideX(
                        begin: -0.2,
                        duration: 400.ms,
                        delay: 200.ms,
                      ),
                    ],
                  ],
                ),
              ),
              
              // Actions
              if (actions != null)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: actions!.asMap().entries.map((entry) {
                    final index = entry.key;
                    final action = entry.value;
                    return action.animate(
                      autoPlay: animated,
                    ).fadeIn(
                      duration: 400.ms,
                      delay: Duration(milliseconds: 300 + (index * 100)),
                    ).scale(
                      begin: const Offset(0.5, 0.5),
                      duration: 400.ms,
                      delay: Duration(milliseconds: 300 + (index * 100)),
                      curve: Curves.easeOutBack,
                    );
                  }).toList(),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLeading(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: leading ??
          IconButton(
            onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: showGradient ? Colors.white : AppColors.textPrimary,
            ),
            style: IconButton.styleFrom(
              backgroundColor: showGradient
                  ? Colors.white.withOpacity(0.2)
                  : AppColors.background,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ).animate(
            autoPlay: animated,
          ).fadeIn(
            duration: 400.ms,
          ).scale(
            begin: const Offset(0.5, 0.5),
            duration: 400.ms,
            curve: Curves.easeOutBack,
          ),
    );
  }
}

// Animated Icon Button for App Bar
class AnimatedAppBarIcon extends StatefulWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color? color;
  final Color? backgroundColor;
  final bool showBadge;
  final String? badgeText;

  const AnimatedAppBarIcon({
    super.key,
    required this.icon,
    required this.onPressed,
    this.color,
    this.backgroundColor,
    this.showBadge = false,
    this.badgeText,
  });

  @override
  State<AnimatedAppBarIcon> createState() => _AnimatedAppBarIconState();
}

class _AnimatedAppBarIconState extends State<AnimatedAppBarIcon> 
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() => _isPressed = true);
        _controller.forward();
      },
      onTapUp: (_) {
        setState(() => _isPressed = false);
        _controller.reverse();
        widget.onPressed();
      },
      onTapCancel: () {
        setState(() => _isPressed = false);
        _controller.reverse();
      },
      child: AnimatedScale(
        scale: _isPressed ? 0.9 : 1.0,
        duration: const Duration(milliseconds: 150),
        child: Container(
          margin: const EdgeInsets.only(left: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: widget.backgroundColor == null
                ? AppColors.primaryGradient
                : null,
            color: widget.backgroundColor,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: (widget.backgroundColor ?? AppColors.primary).withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(
                widget.icon,
                color: widget.color ?? Colors.white,
                size: 24,
              ),
              if (widget.showBadge)
                Positioned(
                  right: -4,
                  top: -4,
                  child: Container(
                    padding: widget.badgeText != null
                        ? const EdgeInsets.symmetric(horizontal: 6, vertical: 2)
                        : const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: AppColors.error,
                      shape: BoxShape.circle,
                    ),
                    child: widget.badgeText != null
                        ? Text(
                            widget.badgeText!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        : null,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

