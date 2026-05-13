import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../controller/home_controller.dart';

class HealthOverviewCard extends StatefulWidget {
  const HealthOverviewCard({super.key});

  @override
  State<HealthOverviewCard> createState() =>
      _HealthOverviewCardState();
}

class _HealthOverviewCardState
    extends State<HealthOverviewCard>
    with SingleTickerProviderStateMixin {

  late AnimationController
      _animationController;

  late Animation<double> fadeAnimation;

  late Animation<Offset>
      slideAnimation;

  @override
  void initState() {
    super.initState();

    _animationController =
        AnimationController(
      vsync: this,
      duration:
          const Duration(milliseconds: 1200),
    );

    fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );

    slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutCubic,
      ),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final controller =
        Get.find<HomeController>();

    return FadeTransition(
      opacity: fadeAnimation,

      child: SlideTransition(
        position: slideAnimation,

        child: GlassCard(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              // TOP ROW
              Row(
                children: [

                  Text(
                    'Health Overview',
                    style:
                        AppTextStyles.titleLarge,
                  ),

                  const Spacer(),

                  TweenAnimationBuilder(
                    duration:
                        const Duration(
                      milliseconds: 800,
                    ),

                    tween: Tween<double>(
                      begin: 0.7,
                      end: 1,
                    ),

                    curve: Curves.elasticOut,

                    builder:
                        (context, scale, child) {

                      return Transform.scale(
                        scale: scale,

                        child: child,
                      );
                    },

                    child: Container(
                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),

                      decoration: BoxDecoration(
                        gradient:
                            AppGradients
                                .primaryGradient,

                        borderRadius:
                            BorderRadius
                                .circular(
                          20,
                        ),

                        boxShadow: [
                          BoxShadow(
                            color:
                                AppColors
                                    .primary
                                    .withOpacity(
                              0.25,
                            ),

                            blurRadius: 14,
                            offset:
                                const Offset(
                              0,
                              6,
                            ),
                          ),
                        ],
                      ),

                      child: const Text(
                        'Excellent',

                        style: TextStyle(
                          color:
                              Colors.white,

                          fontWeight:
                              FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 34),

              // HEALTH SCORE
              Center(
                child: Stack(
                  alignment: Alignment.center,

                  children: [

                    TweenAnimationBuilder(
                      duration:
                          const Duration(
                        seconds: 2,
                      ),

                      tween: Tween<double>(
                        begin: 0,
                        end: 1,
                      ),

                      curve: Curves.easeOutCubic,

                      builder:
                          (context, value, _) {

                        return Transform.scale(
                          scale: value,

                          child: SizedBox(
                            width: 190,
                            height: 190,

                            child: Obx(
                              () =>
                                  CircularProgressIndicator(
                                value: controller
                                        .healthScore
                                        .value /
                                    100,

                                strokeWidth: 14,

                                backgroundColor:
                                    AppColors
                                        .border,

                                valueColor:
                                    const AlwaysStoppedAnimation(
                                  AppColors
                                      .primary,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),

                    Column(
                      children: [

                        Obx(
                          () =>
                              TweenAnimationBuilder<
                                  double>(
                            duration:
                                const Duration(
                              milliseconds:
                                  1200,
                            ),

                            tween:
                                Tween<double>(
                              begin: 0,
                              end: controller
                                  .healthScore
                                  .value
                                  .toDouble(),
                            ),

                            builder:
                                (context,
                                    value,
                                    child) {

                              return Text(
                                value
                                    .toInt()
                                    .toString(),

                                style:
                                    AppTextStyles
                                        .healthScore
                                        .copyWith(
                                  color:
                                      AppColors
                                          .primary,
                                ),
                              );
                            },
                          ),
                        ),

                        Text(
                          'Health Score',

                          style:
                              AppTextStyles
                                  .bodyMedium,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // AI RECOMMENDATION
              TweenAnimationBuilder(
                duration:
                    const Duration(
                  milliseconds: 1400,
                ),

                tween: Tween<double>(
                  begin: 0,
                  end: 1,
                ),

                curve: Curves.easeOut,

                builder:
                    (context, value, child) {

                  return Transform.translate(
                    offset:
                        Offset(0, 30 * (1 - value)),

                    child: Opacity(
                      opacity: value,

                      child: child,
                    ),
                  );
                },

                child: Container(
                  padding:
                      const EdgeInsets.all(
                    18,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.white
                        .withOpacity(0.45),

                    borderRadius:
                        BorderRadius.circular(
                      24,
                    ),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black
                            .withOpacity(0.03),

                        blurRadius: 10,
                      ),
                    ],
                  ),

                  child: Row(
                    children: [

                      Container(
                        padding:
                            const EdgeInsets
                                .all(10),

                        decoration:
                            const BoxDecoration(
                          shape:
                              BoxShape.circle,

                          gradient:
                              AppGradients
                                  .primaryGradient,
                        ),

                        child: const Icon(
                          Icons
                              .auto_awesome_rounded,

                          color:
                              Colors.white,

                          size: 20,
                        ),
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: Text(
                          'AI recommends increasing hydration and improving sleep consistency.',

                          style:
                              AppTextStyles
                                  .bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}