import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/loaders/loading_widget.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController
      _animationController;

  late Animation<double>
      _fadeAnimation;

  late Animation<double>
      _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _animationController =
        AnimationController(
      vsync: this,
      duration: const Duration(
        milliseconds: 1800,
      ),
    );

    _fadeAnimation =
        Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOut,
      ),
    );

    _scaleAnimation =
        Tween<double>(
      begin: 0.82,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutBack,
      ),
    );

    _animationController.forward();

    goNext();
  }

  Future<void> goNext() async {

    await Future.delayed(
      const Duration(seconds: 3),
    );

    Get.offAllNamed(
      AppRoutes.onboarding1,
    );
  }

  @override
  void dispose() {

    _animationController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient:
              AppGradients
                  .softBackgroundGradient,
        ),

        child: Stack(
          alignment: Alignment.center,

          children: [

            Positioned(
              top: -120,
              right: -100,

              child: Container(
                width: 260,
                height: 260,

                decoration:
                    const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient:
                      AppGradients
                          .glowGradient,
                ),
              ),
            ),

            Positioned(
              bottom: -140,
              left: -120,

              child: Container(
                width: 280,
                height: 280,

                decoration:
                    const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient:
                      AppGradients
                          .glowGradient,
                ),
              ),
            ),

            FadeTransition(
              opacity: _fadeAnimation,

              child: ScaleTransition(
                scale: _scaleAnimation,

                child: Column(
                  mainAxisAlignment:
                      MainAxisAlignment.center,

                  children: [

                    Container(
                      width: 120,
                      height: 120,

                      decoration:
                          BoxDecoration(
                        shape:
                            BoxShape.circle,

                        gradient:
                            AppGradients
                                .primaryGradient,

                        boxShadow: [

                          BoxShadow(
                            color:
                                AppColors.primary
                                    .withOpacity(
                              0.35,
                            ),

                            blurRadius: 40,
                            spreadRadius: 4,
                          ),
                        ],
                      ),

                      child: const Icon(
                        Icons.favorite_rounded,
                        color: Colors.white,
                        size: 54,
                      ),
                    ),

                    const SizedBox(
                      height: 28,
                    ),

                    Text(
                      'MediGuardian AI',

                      style:
                          AppTextStyles
                              .headlineMedium
                              .copyWith(
                        color:
                            AppColors.primary,
                      ),
                    ),

                    const SizedBox(
                      height: 12,
                    ),

                    Text(
                      'Smart Healthcare Assistant',

                      style:
                          AppTextStyles
                              .bodyMedium,
                    ),

                    const SizedBox(
                      height: 42,
                    ),

                    const LoadingWidget(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}