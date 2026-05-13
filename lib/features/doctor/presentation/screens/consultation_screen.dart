import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';

class ConsultationScreen
    extends StatelessWidget {
  const ConsultationScreen({
    super.key,
  });

  Widget actionButton(
    IconData icon,
    Color color,
  ) {
    return Container(
      width: 68,
      height: 68,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withOpacity(0.15),
      ),
      child: Icon(
        icon,
        color: color,
        size: 32,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black,
                    AppColors.primary
                        .withOpacity(0.25),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding:
                  const EdgeInsets.all(22),
              child: Column(
                children: [
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                        children: [
                          Text(
                            'Khushi Chouhan',
                            style:
                                AppTextStyles
                                    .headlineMedium
                                    .copyWith(
                              color:
                                  Colors.white,
                            ),
                          ),

                          const SizedBox(
                            height: 6,
                          ),

                          Text(
                            '15:42',
                            style:
                                AppTextStyles
                                    .bodyLarge
                                    .copyWith(
                              color:
                                  Colors.white70,
                            ),
                          ),
                        ],
                      ),

                      const Spacer(),

                      Container(
                        width: 110,
                        height: 160,
                        decoration:
                            BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(
                            24,
                          ),
                          color: Colors
                              .white
                              .withOpacity(
                            0.12,
                          ),
                        ),
                        child: const Icon(
                          Icons.person,
                          color:
                              Colors.white,
                          size: 48,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  Container(
                    padding:
                        const EdgeInsets.all(
                      18,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white
                          .withOpacity(0.08),
                      borderRadius:
                          BorderRadius.circular(
                        22,
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.smart_toy,
                              color:
                                  AppColors
                                      .primary,
                            ),

                            const SizedBox(
                              width: 12,
                            ),

                            Expanded(
                              child: Text(
                                'AI Assistant: Patient stress level elevated.',
                                style:
                                    AppTextStyles
                                        .bodyLarge
                                        .copyWith(
                                      color: Colors
                                          .white,
                                    ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(
                          height: 18,
                        ),

                        TextField(
                          maxLines: 3,
                          decoration:
                              InputDecoration(
                            hintText:
                                'Consultation notes...',
                            filled: true,
                            fillColor:
                                Colors.white
                                    .withOpacity(
                              0.08,
                            ),
                            border:
                                OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.circular(
                                20,
                              ),
                              borderSide:
                                  BorderSide
                                      .none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 34),

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment
                            .spaceEvenly,
                    children: [
                      actionButton(
                        Icons.mic,
                        Colors.white,
                      ),

                      actionButton(
                        Icons.description,
                        Colors.white,
                      ),

                      actionButton(
                        Icons.call_end,
                        Colors.red,
                      ),

                      actionButton(
                        Icons.chat_rounded,
                        Colors.white,
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}