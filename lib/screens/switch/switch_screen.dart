import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/constants/app_colors.dart';
import '../../controllers/device_controller.dart';
import '../../models/device_model.dart';
import '../../widgets/custom_app_bar.dart';

class SwitchScreen extends StatelessWidget {
  const SwitchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final deviceController = Get.find<DeviceController>();

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Device Control',
        subtitle: 'Manage all your devices',
        showGradient: true,
        actions: [
          AnimatedAppBarIcon(icon: Iconsax.search_normal, onPressed: () {}),
          AnimatedAppBarIcon(icon: Iconsax.filter, onPressed: () {}),
        ],
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          const SliverToBoxAdapter(child: SizedBox(height: 8)),

          // Lights Section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
              child: Row(
                children: [
                  const Icon(Iconsax.lamp_on, color: AppColors.primary),
                  const SizedBox(width: 8),
                  const Text(
                    'Lights',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ).animate().fadeIn().slideX(begin: -0.2),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: Obx(
              () => SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final lights = deviceController.getDevicesByType(
                      DeviceType.light,
                    );
                    if (lights.isEmpty) {
                      return const Center(child: Text('No lights available'));
                    }
                    final device = lights[index];
                    return _DeviceControlCard(
                          device: device,
                          onToggle: () =>
                              deviceController.toggleDevice(device.id),
                        )
                        .animate()
                        .fadeIn(delay: Duration(milliseconds: 100 * index))
                        .slideY(begin: 0.2);
                  },
                  childCount: deviceController
                      .getDevicesByType(DeviceType.light)
                      .length,
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          // Fans Section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Row(
                children: [
                  const Icon(Iconsax.wind_2, color: AppColors.primary),
                  const SizedBox(width: 8),
                  const Text(
                    'Fans',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ).animate().fadeIn(delay: 300.ms).slideX(begin: -0.2),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: Obx(
              () => SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final fans = deviceController.getDevicesByType(
                      DeviceType.fan,
                    );
                    if (fans.isEmpty) {
                      return const Center(child: Text('No fans available'));
                    }
                    final device = fans[index];
                    return _FanControlCard(
                          device: device,
                          onToggle: () =>
                              deviceController.toggleDevice(device.id),
                          onSpeedChange: (speed) =>
                              deviceController.setDeviceValue(device.id, speed),
                        )
                        .animate()
                        .fadeIn(
                          delay: Duration(milliseconds: 100 * index + 300),
                        )
                        .slideY(begin: 0.2);
                  },
                  childCount: deviceController
                      .getDevicesByType(DeviceType.fan)
                      .length,
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 20)),
        ],
      ),
    );
  }
}

class _DeviceControlCard extends StatelessWidget {
  final DeviceModel device;
  final VoidCallback onToggle;

  const _DeviceControlCard({required this.device, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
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
      child: Row(
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: device.isOn ? AppColors.primaryGradient : null,
              color: device.isOff ? AppColors.background : null,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              device.icon,
              color: device.isOn ? Colors.white : AppColors.textLight,
              size: 24,
            ),
          ),

          const SizedBox(width: 16),

          // Device info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  device.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  device.room,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          // Toggle switch
          GestureDetector(
            onTap: onToggle,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 56,
              height: 32,
              decoration: BoxDecoration(
                gradient: device.isOn ? AppColors.primaryGradient : null,
                color: device.isOff ? AppColors.borderLight : null,
                borderRadius: BorderRadius.circular(16),
              ),
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 200),
                alignment: device.isOn
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.all(4),
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FanControlCard extends StatelessWidget {
  final DeviceModel device;
  final VoidCallback onToggle;
  final Function(int) onSpeedChange;

  const _FanControlCard({
    required this.device,
    required this.onToggle,
    required this.onSpeedChange,
  });

  @override
  Widget build(BuildContext context) {
    final speed = device.value ?? 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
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
        children: [
          Row(
            children: [
              // Icon
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: device.isOn ? AppColors.primaryGradient : null,
                  color: device.isOff ? AppColors.background : null,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  device.icon,
                  color: device.isOn ? Colors.white : AppColors.textLight,
                  size: 24,
                ),
              ),

              const SizedBox(width: 16),

              // Device info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      device.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      device.room,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              // Toggle switch
              GestureDetector(
                onTap: onToggle,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 56,
                  height: 32,
                  decoration: BoxDecoration(
                    gradient: device.isOn ? AppColors.primaryGradient : null,
                    color: device.isOff ? AppColors.borderLight : null,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: AnimatedAlign(
                    duration: const Duration(milliseconds: 200),
                    alignment: device.isOn
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.all(4),
                      width: 24,
                      height: 24,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          if (device.isOn) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                const Text(
                  'Speed:',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SliderTheme(
                    data: SliderThemeData(
                      activeTrackColor: AppColors.primary,
                      inactiveTrackColor: AppColors.borderLight,
                      thumbColor: AppColors.primary,
                      overlayColor: AppColors.primary.withOpacity(0.2),
                      trackHeight: 4,
                    ),
                    child: Slider(
                      value: speed.toDouble(),
                      min: 0,
                      max: 5,
                      divisions: 5,
                      label: 'Speed $speed',
                      onChanged: (value) => onSpeedChange(value.toInt()),
                    ),
                  ),
                ),
                Text(
                  '$speed',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
