import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/storage_service.dart';
import '../../controllers/device_controller.dart';
import '../../widgets/device_card.dart';
import '../../widgets/section_header.dart';
import '../../widgets/custom_app_bar.dart';
import '../notifications/notifications_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final deviceController = Get.put(DeviceController());
    final storage = Get.find<StorageService>();
    final userName = storage.getUserName() ?? 'User';

    return Scaffold(
      appBar: CustomAppBar(
        title: '${AppStrings.welcomeBack}, $userName!',
        subtitle: 'Control your smart home',
        showGradient: true,
        actions: [
          AnimatedAppBarIcon(
            icon: Iconsax.notification,
            onPressed: () {
              Get.to(
                () => const NotificationsScreen(),
                transition: Transition.rightToLeft,
                duration: const Duration(milliseconds: 300),
              );
            },
            showBadge: true,
            badgeText: '3',
          ),
        ],
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          // Status Cards
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Obx(
                () => Row(
                  children: [
                    Expanded(
                      child: _StatusCard(
                        icon: Iconsax.lamp_on,
                        title: 'Total',
                        value: deviceController.totalDevices.toString(),
                        color: AppColors.info,
                      ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.2),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatusCard(
                        icon: Iconsax.status_up,
                        title: 'Active',
                        value: deviceController.activeDevices.toString(),
                        color: AppColors.success,
                      ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatusCard(
                        icon: Iconsax.pause,
                        title: 'Inactive',
                        value: deviceController.inactiveDevices.toString(),
                        color: AppColors.textLight,
                      ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          // Quick Actions Section
          SliverToBoxAdapter(
            child: SectionHeader(
              title: AppStrings.quickActions,
              onSeeAll: () {},
            ).animate().fadeIn(delay: 400.ms),
          ),

          SliverToBoxAdapter(
            child: SizedBox(
              height: 120,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                physics: const BouncingScrollPhysics(),
                children: [
                  _QuickActionCard(
                    icon: Iconsax.lamp_on,
                    title: 'All Lights',
                    subtitle: 'Turn ON',
                    onTap: () {},
                  ).animate().fadeIn(delay: 500.ms).slideX(begin: 0.2),
                  const SizedBox(width: 12),
                  _QuickActionCard(
                    icon: Iconsax.wind_2,
                    title: 'All Fans',
                    subtitle: 'Turn OFF',
                    onTap: () {},
                  ).animate().fadeIn(delay: 600.ms).slideX(begin: 0.2),
                  const SizedBox(width: 12),
                  _QuickActionCard(
                    icon: Iconsax.moon,
                    title: 'Night Mode',
                    subtitle: 'Activate',
                    onTap: () {},
                  ).animate().fadeIn(delay: 700.ms).slideX(begin: 0.2),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          // Devices Section
          SliverToBoxAdapter(
            child: SectionHeader(
              title: AppStrings.myDevices,
              subtitle: '${deviceController.totalDevices} devices available',
              onSeeAll: () {},
            ).animate().fadeIn(delay: 800.ms),
          ),

          // Device Grid
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: Obx(
              () => SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.85,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                delegate: SliverChildBuilderDelegate((context, index) {
                  final device = deviceController.devices[index];
                  return DeviceCard(
                    device: device,
                    onTap: () => deviceController.toggleDevice(device.id),
                  );
                }, childCount: deviceController.devices.length),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 20)),
        ],
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  const _StatusCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowLight,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, color: Colors.white, size: 28),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
