import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../state/portal_state.dart';
import '../theme/app_theme.dart';
import '../widgets/portal_widgets.dart';

class MarkAttendanceStaffScreen extends StatefulWidget {
  final PortalState state;

  const MarkAttendanceStaffScreen({super.key, required this.state});

  @override
  State<MarkAttendanceStaffScreen> createState() => _MarkAttendanceStaffScreenState();
}

class _MarkAttendanceStaffScreenState extends State<MarkAttendanceStaffScreen> {
  DateTime _selectedDate = DateTime(2026, 12, 22);
  late Map<String, bool> _presentMap;

  @override
  void initState() {
    super.initState();
    _presentMap = {
      'AKP2024CS001': true,
      'AKP2024CS002': false,
      'AKP2024CS003': true,
      'AKP2024CS004': true,
      'AKP2024CS005': true,
    };
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2025),
      lastDate: DateTime(2028),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final students = widget.state.students;
    final presentCount = _presentMap.values.where((v) => v).length;
    final absentCount = students.length - presentCount;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SubPageHeader(
              title: 'Mark attendance',
              trailing: StatusPill.mint('Staff'),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text('CS-301 · Semester 3', style: AppText.mono(12, color: AppColors.primary)),
                  const SizedBox(height: 6),
                  Text('Data Structures', style: AppText.display(26)),
                  const SizedBox(height: 4),
                  Text(
                    'Computer Engineering · ${widget.state.currentUser?.name ?? 'Prof. Tariq Mahmood'}',
                    style: AppText.body(13, color: AppColors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _pickDate,
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(0, 44),
                            backgroundColor: AppColors.surfaceLowest,
                            side: const BorderSide(color: AppColors.outlineVariant),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          icon: const Icon(Icons.calendar_today_outlined, size: 17, color: AppColors.onSurface),
                          label: Text(
                            DateFormat('MM / dd / yyyy').format(_selectedDate),
                            style: AppText.mono(13, color: AppColors.onSurface),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      OutlinedButton(
                        onPressed: () {
                          setState(() {
                            for (final s in students) {
                              _presentMap[s.id] = true;
                            }
                          });
                        },
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(110, 44),
                          backgroundColor: AppColors.surfaceLowest,
                          side: const BorderSide(color: AppColors.outlineVariant),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        child: Text('All present', style: AppText.body(13, weight: FontWeight.w600)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Roll call', style: AppText.body(16, weight: FontWeight.w700)),
                      Text(
                        '$presentCount present · $absentCount absent',
                        style: AppText.mono(12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  ...students.map((stu) {
                    final isPresent = _presentMap[stu.id] ?? true;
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
                            _togglePill(
                              label: 'Present',
                              active: isPresent,
                              activeBg: AppColors.secondaryContainer,
                              activeFg: AppColors.onSecondaryContainer,
                              onTap: () => setState(() => _presentMap[stu.id] = true),
                            ),
                            const SizedBox(width: 6),
                            _togglePill(
                              label: 'Absent',
                              active: !isPresent,
                              activeBg: AppColors.errorContainer,
                              activeFg: AppColors.onErrorContainer,
                              onTap: () => setState(() => _presentMap[stu.id] = false),
                            ),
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
                  widget.state.submitRollCallAttendance('CS-301', _presentMap);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Attendance submitted ($presentCount present, $absentCount absent).')),
                  );
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.fact_check_outlined, size: 19),
                label: const Text('Submit attendance'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _togglePill({
    required String label,
    required bool active,
    required Color activeBg,
    required Color activeFg,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: active ? activeBg : AppColors.surfaceLowest,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: active ? activeBg : AppColors.outlineVariant,
          ),
        ),
        child: Text(
          label,
          style: AppText.body(
            12.5,
            weight: FontWeight.w600,
            color: active ? activeFg : AppColors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
