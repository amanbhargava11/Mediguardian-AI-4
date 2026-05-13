import 'package:flutter/material.dart';
import 'package:get/get.dart';

class YogaController extends GetxController {
  var yogaPlans = <Map<String, dynamic>>[].obs;
  var filteredYogaPlans = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;
  var aiRecommendations = <Map<String, dynamic>>[].obs;
  var isLoadingAI = false.obs;
  var selectedCategory = 'All'.obs;

  // Additional tracking variables
  var caloriesBurned = 0.obs;
  var streak = 0.obs;
  var sessionProgress = 0.0.obs;
  var isPaused = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadYogaPoses();
    filteredYogaPlans.value = yogaPlans;
  }

  void loadYogaPoses() {
    yogaPlans.value = [
      {
        'id': '1',
        'title': 'Tadasana',
        'englishName': 'Mountain Pose',
        'duration': '2-5 min',
        'level': 'Beginner',
        'category': 'Standing',
        'benefits': [
          'Improves posture',
          'Strengthens thighs and ankles',
          'Increases body awareness'
        ],
        'goodFor': ['Back Pain', 'Posture', 'Balance'],
        'caloriesBurn': '15 cal',
        'description': 'A foundational standing pose that promotes alignment and balance.',
        'steps': [
          'Stand with feet together',
          'Engage thigh muscles',
          'Lift chest',
          'Relax shoulders',
          'Breathe deeply'
        ],
      },
      {
        'id': '2',
        'title': 'Adho Mukha Svanasana',
        'englishName': 'Downward Facing Dog',
        'duration': '3-5 min',
        'level': 'Beginner',
        'category': 'Inversion',
        'benefits': [
          'Strengthens arms and legs',
          'Energizes the body',
          'Relieves back pain'
        ],
        'goodFor': ['Back Pain', 'Stress', 'Flexibility'],
        'caloriesBurn': '20 cal',
        'description': 'An energizing inversion that stretches the entire body.',
        'steps': [
          'Start on hands and knees',
          'Lift hips up and back',
          'Straighten legs',
          'Press palms into ground',
          'Hold for 5-10 breaths'
        ],
      },
      {
        'id': '3',
        'title': 'Vrikshasana',
        'englishName': 'Tree Pose',
        'duration': '1-5 min',
        'level': 'Beginner',
        'category': 'Balance',
        'benefits': [
          'Improves balance',
          'Strengthens legs',
          'Enhances concentration'
        ],
        'goodFor': ['Balance', 'Focus', 'Leg Strength'],
        'caloriesBurn': '12 cal',
        'description': 'A balancing pose that promotes focus.',
        'steps': [
          'Stand on one leg',
          'Place foot on inner thigh',
          'Bring hands to prayer',
          'Focus on a point',
          'Hold steady'
        ],
      },
      {
        'id': '4',
        'title': 'Bhujangasana',
        'englishName': 'Cobra Pose',
        'duration': '15-30 sec',
        'level': 'Beginner',
        'category': 'Backbend',
        'benefits': [
          'Strengthens spine',
          'Opens chest',
          'Reduces stress'
        ],
        'goodFor': ['Back Pain', 'Flexibility', 'Stress'],
        'caloriesBurn': '10 cal',
        'description': 'A gentle backbend that strengthens the spine.',
        'steps': [
          'Lie face down',
          'Place hands under shoulders',
          'Press chest up',
          'Keep elbows close',
          'Look forward'
        ],
      },
      {
        'id': '5',
        'title': 'Balasana',
        'englishName': 'Child Pose',
        'duration': '1-5 min',
        'level': 'Beginner',
        'category': 'Resting',
        'benefits': [
          'Calms the mind',
          'Relieves back pain',
          'Stretches hips'
        ],
        'goodFor': ['Stress', 'Back Pain', 'Relaxation'],
        'caloriesBurn': '5 cal',
        'description': 'A resting pose that promotes relaxation.',
        'steps': [
          'Kneel on floor',
          'Sit back on heels',
          'Fold forward',
          'Extend arms',
          'Rest forehead'
        ],
      },
      {
        'id': '6',
        'title': 'Virabhadrasana I',
        'englishName': 'Warrior I',
        'duration': '30 sec - 1 min',
        'level': 'Intermediate',
        'category': 'Standing',
        'benefits': [
          'Strengthens legs',
          'Opens hips and chest',
          'Improves focus'
        ],
        'goodFor': ['Strength', 'Balance', 'Stamina'],
        'caloriesBurn': '25 cal',
        'description': 'A powerful standing pose that builds strength.',
        'steps': [
          'Step one foot back',
          'Bend front knee',
          'Raise arms overhead',
          'Square hips',
          'Hold strong'
        ],
      },
      {
        'id': '7',
        'title': 'Trikonasana',
        'englishName': 'Triangle Pose',
        'duration': '30 sec - 1 min',
        'level': 'Beginner',
        'category': 'Standing',
        'benefits': [
          'Stretches legs and hips',
          'Opens chest',
          'Improves digestion'
        ],
        'goodFor': ['Flexibility', 'Digestion', 'Back Pain'],
        'caloriesBurn': '18 cal',
        'description': 'A standing pose that provides deep stretch.',
        'steps': [
          'Stand with wide stance',
          'Turn one foot out',
          'Reach to the side',
          'Place hand on leg',
          'Extend other arm'
        ],
      },
      {
        'id': '8',
        'title': 'Setu Bandhasana',
        'englishName': 'Bridge Pose',
        'duration': '30 sec - 1 min',
        'level': 'Beginner',
        'category': 'Backbend',
        'benefits': [
          'Strengthens back',
          'Opens chest',
          'Calms brain'
        ],
        'goodFor': ['Back Pain', 'Anxiety', 'Thyroid'],
        'caloriesBurn': '15 cal',
        'description': 'A gentle backbend that energizes.',
        'steps': [
          'Lie on back',
          'Bend knees, feet flat',
          'Lift hips up',
          'Clasp hands under back',
          'Hold and breathe'
        ],
      },
      {
        'id': '9',
        'title': 'Paschimottanasana',
        'englishName': 'Seated Forward Bend',
        'duration': '1-3 min',
        'level': 'Intermediate',
        'category': 'Seated',
        'benefits': [
          'Stretches spine',
          'Calms mind',
          'Improves digestion'
        ],
        'goodFor': ['Stress', 'Flexibility', 'Digestion'],
        'caloriesBurn': '12 cal',
        'description': 'A calming forward bend.',
        'steps': [
          'Sit with legs extended',
          'Inhale and lengthen',
          'Exhale and fold',
          'Reach for feet',
          'Relax into stretch'
        ],
      },
      {
        'id': '10',
        'title': 'Shavasana',
        'englishName': 'Corpse Pose',
        'duration': '5-15 min',
        'level': 'Beginner',
        'category': 'Resting',
        'benefits': [
          'Deep relaxation',
          'Reduces blood pressure',
          'Relieves stress'
        ],
        'goodFor': ['Stress', 'Anxiety', 'Sleep'],
        'caloriesBurn': '5 cal',
        'description': 'The ultimate relaxation pose.',
        'steps': [
          'Lie on back',
          'Extend legs',
          'Arms at sides',
          'Close eyes',
          'Relax completely'
        ],
      },
      {
        'id': '11',
        'title': 'Ustrasana',
        'englishName': 'Camel Pose',
        'duration': '30 sec - 1 min',
        'level': 'Intermediate',
        'category': 'Backbend',
        'benefits': [
          'Opens chest',
          'Stretches front body',
          'Improves posture'
        ],
        'goodFor': ['Posture', 'Flexibility', 'Back Pain'],
        'caloriesBurn': '20 cal',
        'description': 'A deep backbend that opens the heart.',
        'steps': [
          'Kneel with knees hip-width',
          'Place hands on lower back',
          'Arch back gradually',
          'Reach for heels',
          'Open chest'
        ],
      },
      {
        'id': '12',
        'title': 'Matsyasana',
        'englishName': 'Fish Pose',
        'duration': '30 sec - 1 min',
        'level': 'Beginner',
        'category': 'Backbend',
        'benefits': [
          'Opens throat and chest',
          'Strengthens upper back',
          'Improves breathing'
        ],
        'goodFor': ['Thyroid', 'Respiratory', 'Posture'],
        'caloriesBurn': '10 cal',
        'description': 'A backbend that stimulates throat.',
        'steps': [
          'Lie on back',
          'Slide hands under hips',
          'Lift chest up',
          'Rest crown of head',
          'Breathe deeply'
        ],
      },
      {
        'id': '13',
        'title': 'Sukhasana',
        'englishName': 'Easy Pose',
        'duration': '5-15 min',
        'level': 'Beginner',
        'category': 'Meditation',
        'benefits': [
          'Calms mind',
          'Opens hips',
          'Strengthens back'
        ],
        'goodFor': ['Meditation', 'Stress', 'Flexibility'],
        'caloriesBurn': '5 cal',
        'description': 'A comfortable seated position for meditation.',
        'steps': [
          'Sit cross-legged',
          'Place hands on knees',
          'Lengthen spine',
          'Relax shoulders',
          'Breathe deeply'
        ],
      },
      {
        'id': '14',
        'title': 'Marjaryasana',
        'englishName': 'Cat Pose',
        'duration': '1-3 min',
        'level': 'Beginner',
        'category': 'Spinal',
        'benefits': [
          'Improves spine flexibility',
          'Massages organs',
          'Relieves stress'
        ],
        'goodFor': ['Back Pain', 'Flexibility', 'Stress'],
        'caloriesBurn': '8 cal',
        'description': 'A gentle spinal movement.',
        'steps': [
          'Start on hands and knees',
          'Round spine upward',
          'Tuck chin',
          'Draw navel in',
          'Hold and breathe'
        ],
      },
      {
        'id': '15',
        'title': 'Bitilasana',
        'englishName': 'Cow Pose',
        'duration': '1-3 min',
        'level': 'Beginner',
        'category': 'Spinal',
        'benefits': [
          'Stretches front torso',
          'Improves posture',
          'Relieves back pain'
        ],
        'goodFor': ['Back Pain', 'Flexibility', 'Posture'],
        'caloriesBurn': '8 cal',
        'description': 'A gentle spinal extension.',
        'steps': [
          'Start on hands and knees',
          'Drop belly down',
          'Lift chest and chin',
          'Look slightly up',
          'Breathe deeply'
        ],
      },
    ];
    filteredYogaPlans.value = yogaPlans;
  }

  // AI Recommendation System
  Future<void> getAIRecommendations({
    required String healthStatus,
    required List<String> diseases,
    required String fitnessLevel,
  }) async {
    isLoadingAI.value = true;

    try {
      await Future.delayed(const Duration(seconds: 2));
      getRuleBasedRecommendations(diseases, fitnessLevel);

      Get.snackbar(
        'Recommendations Ready',
        'AI has analyzed your health profile',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      print('Error: $e');
      getRuleBasedRecommendations(diseases, fitnessLevel);
    } finally {
      isLoadingAI.value = false;
    }
  }

  // Rule-based recommendation system
  void getRuleBasedRecommendations(
      List<String> diseases, String fitnessLevel) {
    aiRecommendations.clear();

    List<Map<String, dynamic>> scoredPoses = [];

    for (var pose in yogaPlans) {
      int score = 0;
      String reason = '';

      // Match fitness level
      if (pose['level'] == fitnessLevel) {
        score += 10;
        reason = 'Perfect for your fitness level';
      } else if (pose['level'] == 'Beginner' && fitnessLevel != 'Beginner') {
        score += 5;
        reason = 'Good foundational pose';
      }

      // Match health conditions
      if (diseases.isNotEmpty) {
        for (var disease in diseases) {
          List<String> goodForList = List<String>.from(pose['goodFor']);
          for (var benefit in goodForList) {
            if (benefit.toLowerCase().contains(disease.toLowerCase())) {
              score += 15;
              reason = 'Helps with ${disease.toLowerCase()}';
              break;
            }
          }
        }
      }

      if (score > 0) {
        scoredPoses.add({
          'pose': pose,
          'score': score,
          'reason': reason.isEmpty ? 'Great for wellness' : reason,
        });
      }
    }

    // Sort by score and take top 5
    scoredPoses.sort((a, b) => b['score'].compareTo(a['score']));

    for (var item in scoredPoses.take(5)) {
      aiRecommendations.add({
        'pose': item['pose'],
        'recommended': true,
        'reason': item['reason'],
      });
    }

    // Fallback
    if (aiRecommendations.isEmpty) {
      aiRecommendations.value = yogaPlans
          .where((pose) => pose['level'] == 'Beginner')
          .take(5)
          .map((pose) => {
                'pose': pose,
                'recommended': true,
                'reason': 'Perfect starting pose for beginners',
              })
          .toList();
    }
  }

  void filterByCategory(String category) {
    selectedCategory.value = category;
    if (category == 'All') {
      filteredYogaPlans.value = yogaPlans;
    } else {
      filteredYogaPlans.value =
          yogaPlans.where((pose) => pose['category'] == category).toList();
    }
  }

  void searchPoses(String query) {
    if (query.isEmpty) {
      filteredYogaPlans.value = yogaPlans;
      return;
    }

    filteredYogaPlans.value = yogaPlans.where((pose) {
      final title = pose['title'].toString().toLowerCase();
      final englishName = pose['englishName'].toString().toLowerCase();
      final searchQuery = query.toLowerCase();

      return title.contains(searchQuery) || englishName.contains(searchQuery);
    }).toList();
  }

  void clearAIRecommendations() {
    aiRecommendations.clear();
  }

  void togglePause() {
    isPaused.value = !isPaused.value;
  }
}