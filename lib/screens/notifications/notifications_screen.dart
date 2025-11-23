import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/custom_app_bar.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'Notifications',
        subtitle: 'Stay updated with your devices',
        showGradient: true,
        showBackButton: true,
        actions: [
          AnimatedAppBarIcon(
            icon: Iconsax.tick_circle,
            onPressed: () {
              // Mark all as read
              Get.snackbar(
                'Success',
                'All notifications marked as read',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: AppColors.success,
                colorText: Colors.white,
                margin: const EdgeInsets.all(20),
                borderRadius: 12,
                duration: const Duration(seconds: 2),
              );
            },
          ),
        ],
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          // Today Section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: const Text(
                'Today',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ).animate().fadeIn(delay: 100.ms),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _NotificationCard(
                  icon: Iconsax.lamp_on,
                  iconColor: AppColors.primary,
                  title: 'Living Room Light',
                  message: 'Turned ON automatically',
                  time: '5 minutes ago',
                  isUnread: true,
                ).animate().fadeIn(delay: 200.ms).slideX(begin: 0.2),
                _NotificationCard(
                  icon: Iconsax.wind_2,
                  iconColor: AppColors.info,
                  title: 'Bedroom Fan',
                  message: 'Speed changed to level 3',
                  time: '15 minutes ago',
                  isUnread: true,
                ).animate().fadeIn(delay: 300.ms).slideX(begin: 0.2),
                _NotificationCard(
                  icon: Iconsax.warning_2,
                  iconColor: AppColors.warning,
                  title: 'System Alert',
                  message: 'Kitchen Light bulb needs replacement',
                  time: '1 hour ago',
                  isUnread: true,
                ).animate().fadeIn(delay: 400.ms).slideX(begin: 0.2),
              ]),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          // Yesterday Section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: const Text(
                'Yesterday',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ).animate().fadeIn(delay: 500.ms),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _NotificationCard(
                  icon: Iconsax.clock,
                  iconColor: AppColors.success,
                  title: 'Automation Triggered',
                  message: 'Night mode activated at 8:00 PM',
                  time: 'Yesterday, 8:00 PM',
                  isUnread: false,
                ).animate().fadeIn(delay: 600.ms).slideX(begin: 0.2),
                _NotificationCard(
                  icon: Iconsax.electricity,
                  iconColor: AppColors.success,
                  title: 'Energy Saved',
                  message: 'You saved 12% energy yesterday',
                  time: 'Yesterday, 6:30 PM',
                  isUnread: false,
                ).animate().fadeIn(delay: 700.ms).slideX(begin: 0.2),
                _NotificationCard(
                  icon: Iconsax.lamp_charge,
                  iconColor: AppColors.textLight,
                  title: 'Balcony Light',
                  message: 'Turned OFF automatically',
                  time: 'Yesterday, 2:15 PM',
                  isUnread: false,
                ).animate().fadeIn(delay: 800.ms).slideX(begin: 0.2),
              ]),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          // Earlier Section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: const Text(
                'Earlier',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ).animate().fadeIn(delay: 900.ms),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _NotificationCard(
                  icon: Iconsax.setting_2,
                  iconColor: AppColors.primary,
                  title: 'System Update',
                  message: 'New automation features available',
                  time: '2 days ago',
                  isUnread: false,
                ).animate().fadeIn(delay: 1000.ms).slideX(begin: 0.2),
                _NotificationCard(
                  icon: Iconsax.user_add,
                  iconColor: AppColors.info,
                  title: 'Welcome',
                  message: 'Welcome to IoT Home! Get started with your first device',
                  time: '3 days ago',
                  isUnread: false,
                ).animate().fadeIn(delay: 1100.ms).slideX(begin: 0.2),
              ]),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 20)),
        ],
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String message;
  final String time;
  final bool isUnread;

  const _NotificationCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.message,
    required this.time,
    this.isUnread = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: isUnread
            ? LinearGradient(
                colors: [
                  Colors.white,
                  AppColors.primary.withOpacity(0.08),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        color: isUnread ? null : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: isUnread
            ? Border.all(color: AppColors.primary.withOpacity(0.3), width: 2)
            : null,
        boxShadow: [
          BoxShadow(
            color: isUnread
                ? AppColors.primary.withOpacity(0.15)
                : AppColors.shadowLight,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  iconColor.withOpacity(0.15),
                  iconColor.withOpacity(0.08),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: iconColor.withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),

          const SizedBox(width: 16),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: isUnread ? FontWeight.w600 : FontWeight.w500,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    if (isUnread)
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.5),
                              blurRadius: 6,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                      ).animate(
                        onPlay: (controller) => controller.repeat(reverse: true),
                      ).scale(
                        begin: const Offset(1, 1),
                        end: const Offset(1.2, 1.2),
                        duration: const Duration(seconds: 1),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Iconsax.clock,
                      size: 12,
                      color: AppColors.textLight,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      time,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.textLight,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

