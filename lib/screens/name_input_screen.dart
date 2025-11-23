import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_strings.dart';
import '../core/utils/storage_service.dart';
import '../widgets/animated_button.dart';
import 'main_screen.dart';

class NameInputScreen extends StatefulWidget {
  const NameInputScreen({super.key});

  @override
  State<NameInputScreen> createState() => _NameInputScreenState();
}

class _NameInputScreenState extends State<NameInputScreen> {
  final TextEditingController _nameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  Future<void> _saveName() async {
    if (_formKey.currentState!.validate()) {
      final storage = Get.find<StorageService>();
      await storage.setUserName(_nameController.text.trim());
      await storage.setFirstTime(false);
      
      Get.off(
        () => const MainScreen(),
        transition: Transition.rightToLeftWithFade,
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                
                // Welcome illustration
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(40),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.3),
                          blurRadius: 30,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Iconsax.user,
                      size: 80,
                      color: Colors.white,
                    ),
                  )
                      .animate()
                      .fadeIn(duration: const Duration(milliseconds: 600))
                      .scale(
                        begin: const Offset(0.5, 0.5),
                        duration: const Duration(milliseconds: 600),
                        curve: Curves.easeOutBack,
                      ),
                ),
                
                const SizedBox(height: 60),
                
                // Welcome text
                Text(
                  AppStrings.welcome,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                )
                    .animate()
                    .fadeIn(
                      delay: const Duration(milliseconds: 300),
                      duration: const Duration(milliseconds: 600),
                    )
                    .slideX(
                      begin: -0.2,
                      duration: const Duration(milliseconds: 600),
                    ),
                
                const SizedBox(height: 8),
                
                Text(
                  'Let\'s get to know you better',
                  style: const TextStyle(
                    fontSize: 16,
                    color: AppColors.textSecondary,
                  ),
                )
                    .animate()
                    .fadeIn(
                      delay: const Duration(milliseconds: 400),
                      duration: const Duration(milliseconds: 600),
                    )
                    .slideX(
                      begin: -0.2,
                      duration: const Duration(milliseconds: 600),
                    ),
                
                const SizedBox(height: 50),
                
                // Name input field
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      AppStrings.enterYourName,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        hintText: AppStrings.nameHint,
                        prefixIcon: const Icon(Iconsax.user, color: AppColors.primary),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter your name';
                        }
                        if (value.trim().length < 2) {
                          return 'Name must be at least 2 characters';
                        }
                        return null;
                      },
                      textCapitalization: TextCapitalization.words,
                    ),
                  ],
                )
                    .animate()
                    .fadeIn(
                      delay: const Duration(milliseconds: 500),
                      duration: const Duration(milliseconds: 600),
                    )
                    .slideY(
                      begin: 0.2,
                      duration: const Duration(milliseconds: 600),
                    ),
                
                const SizedBox(height: 40),
                
                // Get started button
                AnimatedButton(
                  text: AppStrings.getStarted,
                  icon: Iconsax.arrow_right_3,
                  onPressed: _saveName,
                )
                    .animate()
                    .fadeIn(
                      delay: const Duration(milliseconds: 600),
                      duration: const Duration(milliseconds: 600),
                    )
                    .slideY(
                      begin: 0.2,
                      duration: const Duration(milliseconds: 600),
                    ),
                
                const SizedBox(height: 30),
                
                // Info text
                Center(
                  child: Text(
                    'Your information is stored locally\nand never shared',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textLight,
                    ),
                  ),
                )
                    .animate()
                    .fadeIn(
                      delay: const Duration(milliseconds: 700),
                      duration: const Duration(milliseconds: 600),
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

