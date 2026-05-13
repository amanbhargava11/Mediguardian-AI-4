import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../controller/yoga_controller.dart';
import '../widgets/yoga_pose_card.dart';
import '../widgets/health_input_dialog.dart';

class YogaPlanScreen extends StatelessWidget {
  const YogaPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<YogaController>();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppGradients.softBackgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(controller),
              _buildSearchBar(controller),
              _buildAIButton(controller),
              _buildCategoryChips(controller),
              Expanded(child: _buildYogaList(controller)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(YogaController controller) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, size: 24),
            onPressed: () => Get.back(),
          ),
          Expanded(
            child: Text(
              'Yoga Plans',
              style: AppTextStyles.headlineMedium,
            ),
          ),
          Obx(
            () => controller.aiRecommendations.isNotEmpty
                ? Container(
                    decoration: BoxDecoration(
                      color: Colors.purple.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.clear_all,
                          color: Colors.deepPurple),
                      onPressed: () {
                        controller.clearAIRecommendations();
                        Get.snackbar(
                          'Cleared',
                          'AI recommendations removed',
                          snackPosition: SnackPosition.BOTTOM,
                          duration: const Duration(seconds: 2),
                        );
                      },
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(YogaController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Search poses...',
            hintStyle: TextStyle(color: Colors.grey.shade400),
            prefixIcon: Icon(Icons.search, color: Colors.grey.shade600),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 15,
            ),
          ),
          onChanged: (value) => controller.searchPoses(value),
        ),
      ),
    );
  }

  Widget _buildAIButton(YogaController controller) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Obx(
        () => Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.purple.shade300],
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.deepPurple.withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: controller.isLoadingAI.value
                  ? null
                  : () => _showHealthInputDialog(controller),
              borderRadius: BorderRadius.circular(16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: controller.isLoadingAI.value
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(
                              Icons.psychology_outlined,
                              color: Colors.white,
                              size: 24,
                            ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            controller.isLoadingAI.value
                                ? 'Analyzing Your Health...'
                                : 'AI Personalized Recommendations',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            controller.isLoadingAI.value
                                ? 'Please wait...'
                                : 'Get poses for your health',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white.withOpacity(0.8),
                      size: 16,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChips(YogaController controller) {
    final List<String> categories = [
      'All',
      'Standing',
      'Seated',
      'Backbend',
      'Balance',
      'Resting'
    ];

    return Container(
      height: 50,
      margin: const EdgeInsets.only(bottom: 8),
      child: Obx(
        () => ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: categories.length,
          itemBuilder: (BuildContext context, int index) {
            final String category = categories[index];
            final bool isSelected =
                controller.selectedCategory.value == category;

            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text(category),
                selected: isSelected,
                onSelected: (bool selected) {
                  controller.filterByCategory(category);
                },
                backgroundColor: Colors.white,
                selectedColor: Colors.deepPurple,
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : Colors.deepPurple,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildYogaList(YogaController controller) {
    return Obx(
      () {
        if (controller.aiRecommendations.isNotEmpty) {
          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              _buildAISection(controller),
              const SizedBox(height: 24),
              _buildAllPosesSection(controller),
            ],
          );
        }

        if (controller.filteredYogaPlans.isEmpty) {
          return _buildEmptyState();
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.filteredYogaPlans.length,
          itemBuilder: (BuildContext context, int index) {
            final Map<String, dynamic> plan =
                controller.filteredYogaPlans[index];
            return YogaPoseCard(
              title: plan['title'] ?? '',
              englishName: plan['englishName'] ?? '',
              duration: plan['duration'] ?? '',
              level: plan['level'] ?? '',
              benefits: List<String>.from(plan['benefits'] ?? []),
              caloriesBurn: plan['caloriesBurn'] ?? '',
              description: plan['description'] ?? '',
              steps: List<String>.from(plan['steps'] ?? []),
              goodFor: List<String>.from(plan['goodFor'] ?? []),
            );
          },
        );
      },
    );
  }

  Widget _buildAISection(YogaController controller) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.purple.shade50,
            Colors.blue.shade50,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.deepPurple.shade200,
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.deepPurple, Colors.purple.shade300],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.auto_awesome,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'AI Personalized for You',
                      style: AppTextStyles.headlineSmall.copyWith(
                        color: Colors.deepPurple,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Based on your health profile',
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...controller.aiRecommendations.map<Widget>(
            (Map<String, dynamic> rec) {
              final Map<String, dynamic> pose =
                  rec['pose'] as Map<String, dynamic>;
              return YogaPoseCard(
                title: pose['title'] ?? '',
                englishName: pose['englishName'] ?? '',
                duration: pose['duration'] ?? '',
                level: pose['level'] ?? '',
                benefits: List<String>.from(pose['benefits'] ?? []),
                caloriesBurn: pose['caloriesBurn'] ?? '',
                description: pose['description'] ?? '',
                steps: List<String>.from(pose['steps'] ?? []),
                goodFor: List<String>.from(pose['goodFor'] ?? []),
                isRecommended: true,
                reason: rec['reason'] ?? 'Recommended by AI',
              );
            },
          ).toList(),
        ],
      ),
    );
  }

  Widget _buildAllPosesSection(YogaController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 24,
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'All Yoga Poses',
                style: AppTextStyles.headlineSmall.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        ...controller.filteredYogaPlans.map<Widget>(
          (Map<String, dynamic> plan) => YogaPoseCard(
            title: plan['title'] ?? '',
            englishName: plan['englishName'] ?? '',
            duration: plan['duration'] ?? '',
            level: plan['level'] ?? '',
            benefits: List<String>.from(plan['benefits'] ?? []),
            caloriesBurn: plan['caloriesBurn'] ?? '',
            description: plan['description'] ?? '',
            steps: List<String>.from(plan['steps'] ?? []),
            goodFor: List<String>.from(plan['goodFor'] ?? []),
          ),
        ).toList(),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.search_off,
              size: 64,
              color: Colors.grey.shade400,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'No poses found',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  void _showHealthInputDialog(YogaController controller) {
    Get.dialog(
      HealthInputDialog(
        onSubmit: (String healthStatus, List<String> diseases,
            String fitnessLevel) {
          controller.getAIRecommendations(
            healthStatus: healthStatus,
            diseases: diseases,
            fitnessLevel: fitnessLevel,
          );
        },
      ),
      barrierDismissible: false,
    );
  }
}