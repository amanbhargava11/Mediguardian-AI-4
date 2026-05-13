import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HealthInputDialog extends StatefulWidget {
  final Function(String healthStatus, List<String> diseases, String fitnessLevel)
      onSubmit;

  const HealthInputDialog({
    super.key,
    required this.onSubmit,
  });

  @override
  State<HealthInputDialog> createState() => _HealthInputDialogState();
}

class _HealthInputDialogState extends State<HealthInputDialog> {
  final _healthController = TextEditingController();
  final List<String> _selectedDiseases = [];
  String _selectedLevel = 'Beginner';

  final List<String> commonConditions = [
    'Back Pain',
    'Anxiety',
    'Stress',
    'Diabetes',
    'Hypertension',
    'Arthritis',
    'Asthma',
    'Thyroid',
    'Obesity',
    'Insomnia',
    'Migraine',
    'Depression',
  ];

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.8,
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.psychology, color: Colors.deepPurple),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'AI Health Assessment',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Get personalized recommendations',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Get.back(),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Health Status',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _healthController,
                      decoration: InputDecoration(
                        hintText: 'E.g., Generally healthy...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      maxLines: 2,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Fitness Level',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _buildLevelButton('Beginner', Colors.green),
                        const SizedBox(width: 8),
                        _buildLevelButton('Intermediate', Colors.orange),
                        const SizedBox(width: 8),
                        _buildLevelButton('Advanced', Colors.red),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Health Conditions',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: commonConditions.map((condition) {
                        final isSelected =
                            _selectedDiseases.contains(condition);
                        return FilterChip(
                          label: Text(condition),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              if (selected) {
                                _selectedDiseases.add(condition);
                              } else {
                                _selectedDiseases.remove(condition);
                              }
                            });
                          },
                          selectedColor: Colors.deepPurple.shade100,
                          checkmarkColor: Colors.deepPurple,
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Get.back();
                  widget.onSubmit(
                    _healthController.text.isEmpty
                        ? 'No specific concerns'
                        : _healthController.text,
                    _selectedDiseases,
                    _selectedLevel,
                  );
                },
                icon: const Icon(Icons.auto_awesome),
                label: const Text('Get Recommendations'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLevelButton(String level, Color color) {
    final isSelected = _selectedLevel == level;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedLevel = level),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? color : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: color,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Center(
            child: Text(
              level,
              style: TextStyle(
                color: isSelected ? Colors.white : color,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _healthController.dispose();
    super.dispose();
  }
}