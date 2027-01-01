import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import '../models/portal_models.dart';
import '../state/portal_state.dart';
import '../theme/app_theme.dart';
import '../widgets/portal_widgets.dart';

class AssignmentDetailScreen extends StatefulWidget {
  final PortalState state;
  final AssignmentItem assignment;

  const AssignmentDetailScreen({
    super.key,
    required this.state,
    required this.assignment,
  });

  @override
  State<AssignmentDetailScreen> createState() => _AssignmentDetailScreenState();
}

class _AssignmentDetailScreenState extends State<AssignmentDetailScreen> {
  String? _selectedFileName;

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'zip', 'docx'],
    );
    if (result != null && result.files.isNotEmpty) {
      setState(() => _selectedFileName = result.files.single.name);
    }
  }

  Future<void> _openCreatePdfDialog() async {
    final notesCtrl = TextEditingController();
    final created = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Create PDF Submission', style: AppText.body(17, weight: FontWeight.w700)),
        content: TextField(
          controller: notesCtrl,
          maxLines: 6,
          decoration: const InputDecoration(
            hintText: 'Write your assignment / lab report answers here to generate a PDF...',
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              final doc = pw.Document();
              doc.addPage(
                pw.Page(
                  build: (pw.Context context) => pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(widget.assignment.title,
                          style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 8),
                      pw.Text('${widget.assignment.subjectCode} - ${widget.assignment.subjectName}'),
                      pw.Text('Student: ${widget.state.currentUser?.name ?? ''} (${widget.state.currentUser?.id ?? ''})'),
                      pw.Divider(),
                      pw.SizedBox(height: 12),
                      pw.Text(notesCtrl.text.trim().isEmpty ? 'Assignment Submission' : notesCtrl.text.trim()),
                    ],
                  ),
                ),
              );
              await doc.save();
              final safeCode = widget.assignment.subjectCode.toLowerCase().replaceAll('-', '');
              if (ctx.mounted) {
                Navigator.pop(ctx, 'ayesha_${safeCode}_submission.pdf');
              }
            },
            style: ElevatedButton.styleFrom(minimumSize: const Size(120, 42)),
            child: const Text('Generate PDF'),
          ),
        ],
      ),
    );
    if (created != null) {
      setState(() => _selectedFileName = created);
    }
  }

  void _submit() {
    final file = _selectedFileName ?? widget.assignment.submittedFileName;
    if (file == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please choose a PDF file or generate one first.')),
      );
      return;
    }
    widget.state.submitAssignment(widget.assignment.id, file);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Submitted "$file" successfully!')),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.assignment;
    final isPending = a.status == AssignmentStatus.pending;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SubPageHeader(
              title: 'Assignment detail',
              trailing: isPending
                  ? StatusPill.neutral('Pending')
                  : StatusPill.mint('Submitted', icon: Icons.check_circle_outline_rounded),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text('${a.subjectCode} · ${a.subjectName}', style: AppText.mono(12)),
                  const SizedBox(height: 6),
                  Text(a.title, style: AppText.display(26)),
                  const SizedBox(height: 4),
                  Text('Assigned by ${a.teacherName}', style: AppText.body(13.5, color: AppColors.onSurfaceVariant)),
                  const SizedBox(height: 18),

                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 1.65,
                    children: [
                      _metaCard('Due date', a.dueDateLabel, a.dueTimeLabel, highlight: true),
                      _metaCard('Grading', '${a.maxPoints} pts', a.weightLabel),
                      _metaCard('Format', a.formatLabel, a.maxSizeLabel),
                      _metaCard('Attempts', '${a.usedAttempts} of ${a.maxAttempts} used', 'Resubmission allowed'),
                    ],
                  ),
                  const SizedBox(height: 22),

                  Text('Instructions', style: AppText.body(16, weight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  PortalCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(a.instructions, style: AppText.body(14, color: AppColors.onSurface)),
                        if (a.starterFileName != null) ...[
                          const Divider(height: 24, color: AppColors.borderSubtle),
                          Row(
                            children: [
                              const Icon(Icons.folder_zip_outlined, color: AppColors.onSurfaceVariant),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(a.starterFileName!, style: AppText.mono(12.5, color: AppColors.onSurface)),
                                    Text(a.starterFileSize ?? '142 KB', style: AppText.body(12, color: AppColors.onSurfaceVariant)),
                                  ],
                                ),
                              ),
                              OutlinedButton.icon(
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Downloaded ${a.starterFileName}.')),
                                  );
                                },
                                icon: const Icon(Icons.download_rounded, size: 16),
                                label: const Text('Download'),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Your submission', style: AppText.body(16, weight: FontWeight.w700)),
                      TextButton.icon(
                        onPressed: _openCreatePdfDialog,
                        icon: const Icon(Icons.picture_as_pdf_outlined, size: 17),
                        label: const Text('Make PDF'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: _pickFile,
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceLow,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColors.primary.withOpacity(0.35),
                          style: BorderStyle.solid,
                        ),
                      ),
                      child: Column(
                        children: [
                          const Icon(Icons.upload_file_rounded, size: 30, color: AppColors.primary),
                          const SizedBox(height: 8),
                          Text(
                            _selectedFileName ?? a.submittedFileName ?? 'Choose PDF File',
                            style: AppText.body(14.5, weight: FontWeight.w700, color: AppColors.primary),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Tap to pick a PDF/ZIP file or tap "Make PDF" above',
                            style: AppText.body(12, color: AppColors.onSurfaceVariant),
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
                onPressed: _submit,
                icon: const Icon(Icons.send_rounded, size: 18),
                label: Text(isPending ? 'Submit assignment' : 'Resubmit assignment'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _metaCard(String label, String value, String sub, {bool highlight = false}) {
    return PortalCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppText.body(12, color: AppColors.onSurfaceVariant)),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppText.body(15, weight: FontWeight.w700, color: highlight ? AppColors.primary : AppColors.onSurface),
          ),
          Text(sub, style: AppText.body(12, color: AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }
}
