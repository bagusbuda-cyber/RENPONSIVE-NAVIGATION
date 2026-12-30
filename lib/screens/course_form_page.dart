// 2415051064 - Made Bagus Buda Ariawan
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../models/course.dart';
import '../providers/course_provider.dart';

class CourseFormPage extends StatefulWidget {
  final Course? course;

  const CourseFormPage({super.key, this.course});

  bool get isEditMode => course != null;

  @override
  State<CourseFormPage> createState() => _CourseFormPageState();
}

class _CourseFormPageState extends State<CourseFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _codeController;
  late final TextEditingController _titleController;
  late final TextEditingController _creditsController;

  late String _status;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final existing = widget.course;
    _codeController = TextEditingController(text: existing?.code ?? '');
    _titleController = TextEditingController(text: existing?.title ?? '');
    _creditsController = TextEditingController(
      text: existing != null ? existing.credits.toString() : '',
    );
    const allowedStatus = ['planned', 'active', 'done'];
    _status = (existing != null && allowedStatus.contains(existing.status))
        ? existing.status
        : 'planned';
  }

  @override
  void dispose() {
    _codeController.dispose();
    _titleController.dispose();
    _creditsController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSaving) return;
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    final payload = Course(
      id: widget.course?.id,
      code: _codeController.text.trim().toUpperCase(),
      title: _titleController.text.trim(),
      credits: int.parse(_creditsController.text.trim()),
      status: _status,
    );

    try {
      final provider = context.read<CourseProvider>();

      if (widget.isEditMode) {
        final courseId = widget.course!.id;
        if (courseId == null) {
          throw Exception('ID course tidak tersedia untuk update');
        }
        await provider.updateCourse(courseId, payload);
        if (!context.mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Course ${payload.code} - ${payload.title} berhasil diperbarui',
            ),
          ),
        );
      } else {
        final created = await provider.createCourse(payload);
        if (!context.mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Course ${created.code} - ${created.title} berhasil dibuat (ID: ${created.id ?? '-'})',
            ),
          ),
        );
      }

      Navigator.pop(context, true);
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red.shade700,
          content: Text('Gagal menyimpan perubahan: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.isEditMode;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Course' : 'Tambah Course'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              color: Colors.blue.shade50,
              child: ListTile(
                dense: true,
                leading: const Icon(Icons.badge_outlined),
                title: const Text(
                  studentName,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  isEdit
                      ? 'NIM: $studentId • Form Edit Course (PUT)'
                      : 'NIM: $studentId • Form Create Course (POST)',
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _codeController,
              readOnly: isEdit,
              enabled: !_isSaving,
              textCapitalization: TextCapitalization.characters,
              decoration: InputDecoration(
                labelText: 'Kode Course (contoh: MOB07)',
                helperText: isEdit
                    ? 'Kode course read-only karena digunakan sebagai kunci favorites'
                    : null,
                border: const OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Kode course wajib diisi';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _titleController,
              enabled: !_isSaving,
              decoration: const InputDecoration(
                labelText: 'Judul Course',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Judul course wajib diisi';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _creditsController,
              enabled: !_isSaving,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Jumlah SKS (angka)',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Jumlah SKS wajib diisi';
                }
                final parsed = int.tryParse(value.trim());
                if (parsed == null || parsed <= 0) {
                  return 'SKS harus berupa angka lebih dari 0';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              value: _status,
              decoration: const InputDecoration(
                labelText: 'Status Course',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'planned', child: Text('Planned')),
                DropdownMenuItem(value: 'active', child: Text('Active')),
                DropdownMenuItem(value: 'done', child: Text('Done')),
              ],
              onChanged: _isSaving
                  ? null
                  : (value) {
                      if (value != null) {
                        setState(() => _status = value);
                      }
                    },
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _isSaving ? null : _submit,
              icon: _isSaving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Icon(isEdit ? Icons.save_as : Icons.save),
              label: Text(
                _isSaving
                    ? 'Menyimpan...'
                    : (isEdit ? 'Simpan Perubahan' : 'Simpan Course'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}