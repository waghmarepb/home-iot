import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/constants/app_colors.dart';
import '../models/device_model.dart';

class DeviceCard extends StatefulWidget {
  final DeviceModel device;
  final VoidCallback onTap;

  const DeviceCard({
    super.key,
    required this.device,
    required this.onTap,
  });

  @override
  State<DeviceCard> createState() => _DeviceCardState();
}

class _DeviceCardState extends State<DeviceCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isOn = widget.device.isOn;
    
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onTap();
        _controller.forward().then((_) => _controller.reverse());
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.identity()..scale(_isPressed ? 0.95 : 1.0),
        decoration: BoxDecoration(
          gradient: isOn
              ? AppColors.primaryGradient
              : const LinearGradient(
                  colors: [Colors.white, Color(0xFFF5F5F5)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: isOn 
                  ? AppColors.primary.withOpacity(0.3)
                  : AppColors.shadowLight,
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon with glow effect
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isOn 
                      ? Colors.white.withOpacity(0.2)
                      : AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  widget.device.icon,
                  color: isOn ? Colors.white : AppColors.primary,
                  size: 28,
                ),
              ).animate(
                onPlay: (controller) => _controller,
              ).scale(
                begin: const Offset(1, 1),
                end: const Offset(1.2, 1.2),
              ),
              
              const Spacer(),
              
              // Device name
              Text(
                widget.device.name,
                style: TextStyle(
                  color: isOn ? Colors.white : AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              
              const SizedBox(height: 4),
              
              // Room name
              Text(
                widget.device.room,
                style: TextStyle(
                  color: isOn 
                      ? Colors.white.withOpacity(0.8)
                      : AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
              
              const SizedBox(height: 8),
              
              // Status indicator
              Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: isOn ? Colors.white : AppColors.deviceOff,
                      shape: BoxShape.circle,
                      boxShadow: isOn
                          ? [
                              BoxShadow(
                                color: Colors.white.withOpacity(0.5),
                                blurRadius: 4,
                                spreadRadius: 1,
                              ),
                            ]
                          : null,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    isOn ? 'ON' : 'OFF',
                    style: TextStyle(
                      color: isOn 
                          ? Colors.white
                          : AppColors.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ).animate(
      effects: [
        const FadeEffect(duration: Duration(milliseconds: 400)),
        const ScaleEffect(
          begin: Offset(0.8, 0.8),
          duration: Duration(milliseconds: 400),
          curve: Curves.easeOutBack,
        ),
      ],
    );
  }
}

