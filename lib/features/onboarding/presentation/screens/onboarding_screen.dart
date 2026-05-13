import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/onboarding_controller.dart';
import 'onboarding_screen_1.dart';
import 'onboarding_screen_2.dart';
import 'onboarding_screen_3.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final controller = Get.put(
      OnboardingController(),
    );

    final pages = [

      const OnboardingScreen1(),

      const OnboardingScreen2(),

      const OnboardingScreen3(),
    ];

    return Scaffold(

      backgroundColor: const Color(0xFFF7FCFA),

      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF7FCFA),
              Color(0xFFEAF8F4),
            ],
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 20,
            ),

            child: Column(
              children: [

                // TOP BAR

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,

                  children: [

                    Obx(
                      () => AnimatedOpacity(
                        duration: const Duration(
                          milliseconds: 250,
                        ),

                        opacity:
                            controller.isLastPage.value
                                ? 0
                                : 1,

                        child: TextButton(

                          onPressed:
                              controller.skip,

                          child: const Text(
                            'Skip',

                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.black54,
                            ),
                          ),
                        ),
                      ),
                    ),

                    Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.white
                            .withValues(alpha: 0.55),

                        borderRadius:
                            BorderRadius.circular(18),

                        border: Border.all(
                          color: Colors.white
                              .withValues(alpha: 0.7),
                        ),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black
                                .withValues(alpha: 0.04),

                            blurRadius: 12,
                          ),
                        ],
                      ),

                      child: const Text(
                        'MediGuardian AI',

                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF009E7F),
                        ),
                      ),
                    ),
                  ],
                ),

                // PAGE VIEW

                Expanded(
                  child: PageView.builder(

                    controller:
                        controller.pageController,

                    itemCount: pages.length,

                    physics:
                        const BouncingScrollPhysics(),

                    onPageChanged:
                        controller.onPageChanged,

                    itemBuilder: (
                      context,
                      index,
                    ) {

                      return AnimatedSwitcher(
                        duration: const Duration(
                          milliseconds: 450,
                        ),

                        child: pages[index],
                      );
                    },
                  ),
                ),

                // PAGE INDICATORS

                Obx(
                  () => Row(
                    mainAxisAlignment:
                        MainAxisAlignment.center,

                    children: List.generate(
                      pages.length,

                      (index) {

                        final isActive =
                            controller
                                    .currentPage
                                    .value ==
                                index;

                        return AnimatedContainer(
                          duration: const Duration(
                            milliseconds: 350,
                          ),

                          margin:
                              const EdgeInsets.symmetric(
                            horizontal: 4,
                          ),

                          width:
                              isActive ? 34 : 10,

                          height: 10,

                          decoration: BoxDecoration(

                            gradient: isActive
                                ? const LinearGradient(
                                    begin:
                                        Alignment
                                            .topLeft,

                                    end:
                                        Alignment
                                            .bottomRight,

                                    colors: [
                                      Color(
                                        0xFF00C9A7,
                                      ),
                                      Color(
                                        0xFF00E0B8,
                                      ),
                                    ],
                                  )
                                : null,

                            color: isActive
                                ? null
                                : const Color(
                                    0xFFD9D9D9,
                                  ),

                            borderRadius:
                                BorderRadius.circular(
                              30,
                            ),

                            boxShadow: isActive
                                ? [
                                    BoxShadow(
                                      color: const Color(
                                        0xFF00C9A7,
                                      ).withValues(
                                        alpha: 0.25,
                                      ),

                                      blurRadius: 12,
                                    ),
                                  ]
                                : null,
                          ),
                        );
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // BUTTON

                SizedBox(
                  width: double.infinity,
                  height: 58,

                  child: Obx(
                    () => ElevatedButton(

                      style:
                          ElevatedButton.styleFrom(

                        backgroundColor:
                            const Color(
                          0xFF00C9A7,
                        ),

                        elevation: 0,

                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                            18,
                          ),
                        ),
                      ),

                      onPressed:
                          controller.nextPage,

                      child: Row(
                        mainAxisAlignment:
                            MainAxisAlignment.center,

                        children: [

                          Text(
                            controller
                                    .isLastPage
                                    .value
                                ? 'Continue'
                                : 'Next',

                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight:
                                  FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(width: 10),

                          const Icon(
                            Icons
                                .arrow_forward_rounded,

                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 14),
              ],
            ),
          ),
        ),
      ),
    );
  }
}