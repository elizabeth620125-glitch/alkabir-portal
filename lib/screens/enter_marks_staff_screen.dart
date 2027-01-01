import 'package:flutter/material.dart';
import '../state/portal_state.dart';
import '../theme/app_theme.dart';
import '../widgets/portal_widgets.dart';

class EnterMarksStaffScreen extends StatefulWidget {
  final PortalState state;

  const EnterMarksStaffScreen({super.key, required this.state});

  @override
  State<EnterMarksStaffScreen> createState() => _EnterMarksStaffScreenState();
}

class _EnterMarksStaffScreenState extends State<EnterMarksStaffScreen> {
  String _examType = 'Sessional 1';
  final Map<String, TextEditingController> _controllers = {};

  @override
  void initState() {
    super.initState();
    _loadControllers();
  }

  void _loadControllers() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    _controllers.clear();
    for (final stu in widget.state.students) {
      final score = widget.state.getMarkScore(stu.id, 'CS-301', _examType);
      _controllers[stu.id] = TextEditingController(
        text: score != null ? score.toString() : '',
      );
    }
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final students = widget.state.students;
    final enteredCount = _controllers.values.where((c) => c.text.trim().isNotEmpty).length;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SubPageHeader(
              title: 'Enter marks',
              trailing: StatusPill.mint('Staff'),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text('CS-301 · Semester 3 · Max 100 marks', style: AppText.mono(12, color: AppColors.primary)),
                  const SizedBox(height: 6),
                  Text('Data Structures', style: AppText.display(26)),
                  const SizedBox(height: 4),
                  Text(
                    'Computer Engineering · ${widget.state.currentUser?.name ?? 'Prof. Tariq Mahmood'}',
                    style: AppText.body(13, color: AppColors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 16),

                  // Segmented Exam Selector
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceLow,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.outlineVariant.withOpacity(0.5)),
                    ),
                    child: Row(
                      children: ['Sessional 1', 'Sessional 2', 'Final'].map((tab) {
                        final active = _examType == tab;
                        return Expanded(
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                _examType = tab;
                                _loadControllers();
                              });
                            },
                            borderRadius: BorderRadius.circular(9),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: active ? AppColors.primary : Colors.transparent,
                                borderRadius: BorderRadius.circular(9),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                tab,
                                style: AppText.body(
                                  13,
                                  weight: FontWeight.w700,
                                  color: active ? Colors.white : AppColors.onSurface,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Students', style: AppText.body(16, weight: FontWeight.w700)),
                      Text('$enteredCount / ${students.length} entered', style: AppText.mono(12)),
                    ],
                  ),
                  const SizedBox(height: 12),

                  ...students.map((stu) {
                    final ctrl = _controllers[stu.id]!;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: PortalCard(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(stu.name, style: AppText.body(15, weight: FontWeight.w700)),
                                  const SizedBox(height: 2),
                                  Text(stu.id, style: AppText.mono(12)),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 78,
                              child: TextField(
                                controller: ctrl,
                                keyboardType: TextInputType.number,
                                textAlign: TextAlign.center,
                                onChanged: (_) => setState(() {}),
                                style: AppText.mono(14, weight: FontWeight.w700, color: AppColors.onSurface),
                                decoration: const InputDecoration(
                                  hintText: '0-100',
                                  contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text('/ 100', style: AppText.mono(12.5)),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
              decoration: const BoxDecoration(
                color: AppColors.surfaceLowest,
                border: Border(top: BorderSide(color: AppColors.borderSubtle)),
              ),
              child: ElevatedButton.icon(
                onPressed: () {
                  final scores = <String, int?>{};
                  for (final entry in _controllers.entries) {
                    final val = int.tryParse(entry.value.text.trim());
                    scores[entry.key] = val?.clamp(0, 100);
                  }
                  widget.state.saveMarks('CS-301', _examType, scores);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Saved $_examType marks for CS-301.')),
                  );
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.save_outlined, size: 19),
                label: const Text('Save marks'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
