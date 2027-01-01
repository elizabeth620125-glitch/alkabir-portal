import 'package:flutter/material.dart';
import '../state/portal_state.dart';
import '../theme/app_theme.dart';
import '../widgets/portal_widgets.dart';

class StudentMarksScreen extends StatefulWidget {
  final PortalState state;

  const StudentMarksScreen({super.key, required this.state});

  @override
  State<StudentMarksScreen> createState() => _StudentMarksScreenState();
}

class _StudentMarksScreenState extends State<StudentMarksScreen> {
  int _selectedSem = 3;

  @override
  Widget build(BuildContext context) {
    final user = widget.state.currentUser!;
    final marks = widget.state.getMarksFor(user.id, semester: _selectedSem);
    final avg = _selectedSem == 3 ? widget.state.getAggregatePercentage(user.id) : 81.4;
    final sgpa = _selectedSem == 3 ? '3.78' : (_selectedSem == 2 ? '3.65' : '3.52');

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        Text('${user.id} · ${user.department}', style: AppText.mono(12)),
        const SizedBox(height: 6),
        Text('Semester $_selectedSem Marks', style: AppText.display(26)),
        const SizedBox(height: 12),

        Wrap(
          spacing: 8,
          children: [3, 2, 1].map((sem) {
            final active = _selectedSem == sem;
            return ChoiceChip(
              label: Text(
                'Sem $sem',
                style: AppText.body(
                  12.5,
                  weight: FontWeight.w600,
                  color: active ? Colors.white : AppColors.onSurface,
                ),
              ),
              selected: active,
              selectedColor: AppColors.primary,
              backgroundColor: AppColors.surfaceLowest,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(999),
                side: BorderSide(color: active ? AppColors.primary : AppColors.outlineVariant),
              ),
              showCheckmark: false,
              onSelected: (_) => setState(() => _selectedSem = sem),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),

        Row(
          children: [
            Expanded(
              child: PortalCard(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Term SGPA', style: AppText.body(12, color: AppColors.onSurfaceVariant)),
                    const SizedBox(height: 6),
                    Text(sgpa, style: AppText.body(26, weight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Text('18 total credits', style: AppText.body(12, weight: FontWeight.w600, color: AppColors.secondary)),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: PortalCard(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Aggregate', style: AppText.body(12, color: AppColors.onSurfaceVariant)),
                    const SizedBox(height: 6),
                    Text('${avg.toStringAsFixed(1)}%', style: AppText.body(26, weight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Text('5 subjects graded', style: AppText.body(12, color: AppColors.onSurfaceVariant)),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),

        Text('Subject-wise marks', style: AppText.body(16, weight: FontWeight.w700)),
        const SizedBox(height: 10),

        PortalCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
                decoration: const BoxDecoration(
                  color: AppColors.surfaceLow,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
                ),
                child: Row(
                  children: [
                    Expanded(flex: 5, child: Text('Subject', style: AppText.body(12, weight: FontWeight.w600, color: AppColors.onSurfaceVariant))),
                    Expanded(flex: 2, child: Text('Marks', textAlign: TextAlign.right, style: AppText.body(12, weight: FontWeight.w600, color: AppColors.onSurfaceVariant))),
                    Expanded(flex: 2, child: Text('Total', textAlign: TextAlign.right, style: AppText.body(12, weight: FontWeight.w600, color: AppColors.onSurfaceVariant))),
                    Expanded(flex: 2, child: Text('%', textAlign: TextAlign.right, style: AppText.body(12, weight: FontWeight.w600, color: AppColors.onSurfaceVariant))),
                  ],
                ),
              ),
              if (marks.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text('Archived transcript for Semester $_selectedSem: All 5 subjects passed (Aggregate 81.4%).',
                      style: AppText.body(13, color: AppColors.onSurfaceVariant)),
                )
              else
                ...marks.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final m = entry.value;
                  final sub = widget.state.subjects.firstWhere(
                    (s) => s.code == m.subjectCode,
                    orElse: () => widget.state.subjects.first,
                  );
                  final score = m.totalMarks;
                  return Column(
                    children: [
                      if (idx > 0) const Divider(height: 1, color: AppColors.borderSubtle),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 5,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(sub.name, style: AppText.body(14, weight: FontWeight.w700)),
                                  Text(sub.code, style: AppText.mono(11.5, color: AppColors.primary)),
                                ],
                              ),
                            ),
                            Expanded(flex: 2, child: Text('$score', textAlign: TextAlign.right, style: AppText.mono(13))),
                            Expanded(flex: 2, child: Text('100', textAlign: TextAlign.right, style: AppText.mono(13))),
                            Expanded(
                              flex: 2,
                              child: Text(
                                '$score%',
                                textAlign: TextAlign.right,
                                style: AppText.mono(
                                  13,
                                  weight: FontWeight.w700,
                                  color: score >= 80 ? AppColors.secondary : AppColors.onSurface,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }),
            ],
          ),
        ),
      ],
    );
  }
}
