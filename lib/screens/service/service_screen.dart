import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/custom_app_bar.dart';

class ServiceScreen extends StatelessWidget {
  const ServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Services',
        subtitle: 'Automation & smart features',
        showGradient: true,
        actions: [
          AnimatedAppBarIcon(icon: Iconsax.add_circle, onPressed: () {}),
          AnimatedAppBarIcon(icon: Iconsax.setting_2, onPressed: () {}),
        ],
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          const SliverToBoxAdapter(child: SizedBox(height: 8)),

          // Service Grid
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              delegate: SliverChildListDelegate([
                _ServiceCard(
                      icon: Iconsax.setting_35,
                      title: 'Automation',
                      subtitle: 'Set rules',
                      color: AppColors.primary,
                      onTap: () {},
                    )
                    .animate()
                    .fadeIn(delay: 100.ms)
                    .scale(begin: const Offset(0.8, 0.8)),
                _ServiceCard(
                      icon: Iconsax.calendar,
                      title: 'Scheduling',
                      subtitle: 'Plan routines',
                      color: AppColors.info,
                      onTap: () {},
                    )
                    .animate()
                    .fadeIn(delay: 200.ms)
                    .scale(begin: const Offset(0.8, 0.8)),
                _ServiceCard(
                      icon: Iconsax.emoji_happy,
                      title: 'Scenes',
                      subtitle: 'Quick modes',
                      color: AppColors.warning,
                      onTap: () {},
                    )
                    .animate()
                    .fadeIn(delay: 300.ms)
                    .scale(begin: const Offset(0.8, 0.8)),
                _ServiceCard(
                      icon: Iconsax.chart,
                      title: 'Statistics',
                      subtitle: 'Usage data',
                      color: AppColors.success,
                      onTap: () {},
                    )
                    .animate()
                    .fadeIn(delay: 400.ms)
                    .scale(begin: const Offset(0.8, 0.8)),
                _ServiceCard(
                      icon: Iconsax.timer,
                      title: 'Timers',
                      subtitle: 'Set countdowns',
                      color: AppColors.error,
                      onTap: () {},
                    )
                    .animate()
                    .fadeIn(delay: 500.ms)
                    .scale(begin: const Offset(0.8, 0.8)),
                _ServiceCard(
                      icon: Iconsax.notification,
                      title: 'Notifications',
                      subtitle: 'Alerts & alerts',
                      color: const Color(0xFF9C27B0),
                      onTap: () {},
                    )
                    .animate()
                    .fadeIn(delay: 600.ms)
                    .scale(begin: const Offset(0.8, 0.8)),
              ]),
            ),
          ),

          // Recent Activities Section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: const Text(
                'Recent Activities',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ).animate().fadeIn(delay: 700.ms),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _ActivityItem(
                  icon: Iconsax.lamp_on,
                  title: 'Living Room Light',
                  subtitle: 'Turned ON',
                  time: '2 minutes ago',
                ).animate().fadeIn(delay: 800.ms).slideX(begin: 0.2),
                _ActivityItem(
                  icon: Iconsax.wind_2,
                  title: 'Bedroom Fan',
                  subtitle: 'Speed changed to 3',
                  time: '15 minutes ago',
                ).animate().fadeIn(delay: 900.ms).slideX(begin: 0.2),
                _ActivityItem(
                  icon: Iconsax.lamp_charge,
                  title: 'Kitchen Light',
                  subtitle: 'Turned OFF',
                  time: '1 hour ago',
                ).animate().fadeIn(delay: 1000.ms).slideX(begin: 0.2),
              ]),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 20)),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _ServiceCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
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
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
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

class _ActivityItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String time;

  const _ActivityItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowLight,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: const TextStyle(fontSize: 11, color: AppColors.textLight),
          ),
        ],
      ),
    );
  }
}
