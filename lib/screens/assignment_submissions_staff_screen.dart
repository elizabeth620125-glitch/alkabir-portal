import 'package:flutter/material.dart';
import '../state/portal_state.dart';
import '../theme/app_theme.dart';
import '../widgets/portal_widgets.dart';

class AssignmentSubmissionsStaffScreen extends StatefulWidget {
  final PortalState state;

  const AssignmentSubmissionsStaffScreen({super.key, required this.state});

  @override
  State<AssignmentSubmissionsStaffScreen> createState() => _AssignmentSubmissionsStaffScreenState();
}

class _AssignmentSubmissionsStaffScreenState extends State<AssignmentSubmissionsStaffScreen> {
  String _filter = 'All';

  @override
  Widget build(BuildContext context) {
    final all = widget.state.staffSubmissions;
    final submitted = all.where((s) => s.isSubmitted).toList();
    final pending = all.where((s) => !s.isSubmitted).toList();

    final filtered = _filter == 'Submitted'
        ? submitted
        : (_filter == 'Pending' ? pending : all);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SubPageHeader(
              title: 'Submissions',
              trailing: StatusPill.mint('Staff'),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text('CS-301 · Data Structures · Sem 3', style: AppText.mono(12)),
                  const SizedBox(height: 6),
                  Text('Linked List Implementation', style: AppText.display(26)),
                  const SizedBox(height: 4),
                  Text(
                    'Due Dec 28, 2026 · ${submitted.length} of ${all.length} students submitted',
                    style: AppText.body(13, color: AppColors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 16),

                  PortalCard(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        const Icon(Icons.folder_zip_outlined, color: AppColors.primary),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('linked_list_starter.zip', style: AppText.mono(12.5, color: AppColors.onSurface)),
                              Text('Assignment file · 128 KB', style: AppText.body(12, color: AppColors.onSurfaceVariant)),
                            ],
                          ),
                        ),
                        OutlinedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Downloaded linked_list_starter.zip')),
                            );
                          },
                          icon: const Icon(Icons.download_rounded, size: 16),
                          label: const Text('File'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  Wrap(
                    spacing: 8,
                    children: [
                      ('All', 'All (${all.length})'),
                      ('Submitted', 'Submitted (${submitted.length})'),
                      ('Pending', 'Pending (${pending.length})'),
                    ].map((entry) {
                      final active = _filter == entry.$1;
                      return ChoiceChip(
                        label: Text(
                          entry.$2,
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
                        onSelected: (_) => setState(() => _filter = entry.$1),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 14),

                  ...filtered.map((item) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: PortalCard(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(item.studentName, style: AppText.body(15, weight: FontWeight.w700)),
                                      Text(item.studentId, style: AppText.mono(12)),
                                    ],
                                  ),
                                  item.isSubmitted
                                      ? StatusPill.mint('Submitted')
                                      : StatusPill.neutral('Pending'),
                                ],
                              ),
                              const SizedBox(height: 10),
                              if (item.isSubmitted)
                                Row(
                                  children: [
                                    const Icon(Icons.description_outlined, size: 18, color: AppColors.primary),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(item.fileName ?? '', style: AppText.mono(12.5, color: AppColors.onSurface)),
                                          Text(item.fileMeta ?? '', style: AppText.body(11.5, color: AppColors.onSurfaceVariant)),
                                        ],
                                      ),
                                    ),
                                    OutlinedButton.icon(
                                      onPressed: () {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text('Downloaded ${item.fileName}')),
                                        );
                                      },
                                      icon: const Icon(Icons.download_rounded, size: 16),
                                      label: const Text('Get'),
                                    ),
                                  ],
                                )
                              else
                                Text(
                                  'No submission uploaded yet',
                                  style: AppText.body(13, color: AppColors.onSurfaceVariant),
                                ),
                            ],
                          ),
                        ),
                      )),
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
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Downloading ${submitted.length} submitted PDFs as archive...')),
                  );
                },
                icon: const Icon(Icons.folder_zip_outlined, size: 19),
                label: Text('Download all submitted (${submitted.length})'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
