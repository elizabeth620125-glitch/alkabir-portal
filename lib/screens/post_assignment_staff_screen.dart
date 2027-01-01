import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../state/portal_state.dart';
import '../theme/app_theme.dart';
import '../widgets/portal_widgets.dart';

class PostAssignmentStaffScreen extends StatefulWidget {
  final PortalState state;

  const PostAssignmentStaffScreen({super.key, required this.state});

  @override
  State<PostAssignmentStaffScreen> createState() => _PostAssignmentStaffScreenState();
}

class _PostAssignmentStaffScreenState extends State<PostAssignmentStaffScreen> {
  String _selectedSubjectCode = 'CS-301';
  final _titleCtrl = TextEditingController(text: 'Linked List Implementation');
  final _instrCtrl = TextEditingController(
    text: 'Implement singly and doubly linked lists with insert, delete, and reverse operations in C++. Submit source code and test outputs as a single PDF.',
  );
  DateTime _dueDate = DateTime(2026, 12, 28);
  TimeOfDay _dueTime = const TimeOfDay(hour: 23, minute: 59);
  String? _starterFileName;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _instrCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    final res = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'zip', 'docx'],
    );
    if (res != null && res.files.isNotEmpty) {
      setState(() => _starterFileName = res.files.single.name);
    }
  }

  @override
  Widget build(BuildContext context) {
    final subjects = widget.state.subjects;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SubPageHeader(
              title: 'Post assignment',
              trailing: StatusPill.mint('Staff'),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text('Computer Engineering · Semester 3', style: AppText.mono(12)),
                  const SizedBox(height: 6),
                  Text('New assignment', style: AppText.display(26)),
                  const SizedBox(height: 18),

                  Text('Subject', style: AppText.body(13.5, weight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    value: _selectedSubjectCode,
                    decoration: const InputDecoration(),
                    items: subjects
                        .map((s) => DropdownMenuItem(
                              value: s.code,
                              child: Text('${s.code} · ${s.name}', style: AppText.body(14)),
                            ))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _selectedSubjectCode = v);
                    },
                  ),
                  const SizedBox(height: 16),

                  Text('Assignment title', style: AppText.body(13.5, weight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _titleCtrl,
                    decoration: const InputDecoration(hintText: 'Enter assignment title'),
                  ),
                  const SizedBox(height: 16),

                  Text('Instructions', style: AppText.body(13.5, weight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _instrCtrl,
                    maxLines: 4,
                    decoration: const InputDecoration(hintText: 'Write detailed instructions...'),
                  ),
                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Due date', style: AppText.body(13.5, weight: FontWeight.w600)),
                            const SizedBox(height: 6),
                            OutlinedButton(
                              onPressed: () async {
                                final p = await showDatePicker(
                                  context: context,
                                  initialDate: _dueDate,
                                  firstDate: DateTime(2025),
                                  lastDate: DateTime(2028),
                                );
                                if (p != null) setState(() => _dueDate = p);
                              },
                              style: OutlinedButton.styleFrom(
                                minimumSize: const Size(double.infinity, 48),
                                backgroundColor: AppColors.surfaceLowest,
                                side: const BorderSide(color: AppColors.outlineVariant),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(DateFormat('MM/dd/yyyy').format(_dueDate), style: AppText.mono(13, color: AppColors.onSurface)),
                                  const Icon(Icons.calendar_today_outlined, size: 17, color: AppColors.onSurfaceVariant),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Due time', style: AppText.body(13.5, weight: FontWeight.w600)),
                            const SizedBox(height: 6),
                            OutlinedButton(
                              onPressed: () async {
                                final t = await showTimePicker(context: context, initialTime: _dueTime);
                                if (t != null) setState(() => _dueTime = t);
                              },
                              style: OutlinedButton.styleFrom(
                                minimumSize: const Size(double.infinity, 48),
                                backgroundColor: AppColors.surfaceLowest,
                                side: const BorderSide(color: AppColors.outlineVariant),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(_dueTime.format(context), style: AppText.mono(13, color: AppColors.onSurface)),
                                  const Icon(Icons.access_time_rounded, size: 17, color: AppColors.onSurfaceVariant),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  Text('Reference file (optional)', style: AppText.body(13.5, weight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  InkWell(
                    onTap: _pickFile,
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceLow,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.outlineVariant),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.attach_file_rounded, color: AppColors.primary),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _starterFileName ?? 'Attach starter kit or PDF',
                                  style: AppText.body(14, weight: FontWeight.w700),
                                ),
                                Text(
                                  'Optional · PDF, ZIP, or DOCX',
                                  style: AppText.body(12, color: AppColors.onSurfaceVariant),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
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
                  if (_titleCtrl.text.trim().isEmpty) return;
                  final sub = subjects.firstWhere((s) => s.code == _selectedSubjectCode);
                  widget.state.publishAssignment(
                    subjectCode: sub.code,
                    subjectName: sub.name,
                    title: _titleCtrl.text.trim(),
                    instructions: _instrCtrl.text.trim(),
                    dueDateLabel: DateFormat('MMM d, yyyy').format(_dueDate),
                    dueTimeLabel: _dueTime.format(context),
                    starterFileName: _starterFileName,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Assignment published to students!')),
                  );
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.upload_rounded, size: 19),
                label: const Text('Publish assignment'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
