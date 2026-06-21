import 'package:flutter/material.dart';

import '../models/task.dart';
import '../services/task_store.dart';
import '../utils/firebase_errors.dart';
import '../widgets/app_feedback.dart';
import '../widgets/planeja_button.dart';
import '../widgets/planeja_scaffold.dart';
import '../widgets/planeja_text_field.dart';

class TaskDescriptionScreen extends StatefulWidget {
  const TaskDescriptionScreen({
    super.key,
    required this.selectedDate,
    this.task,
  });

  final DateTime selectedDate;
  final Task? task;

  bool get isEditing => task != null;

  @override
  State<TaskDescriptionScreen> createState() => _TaskDescriptionScreenState();
}

class _TaskDescriptionScreenState extends State<TaskDescriptionScreen> {
  late final TextEditingController _descriptionController;
  bool _isSaving = false;

  String get _formattedDate {
    final date = widget.selectedDate;
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return 'Dia $day/$month/${date.year}';
  }

  @override
  void initState() {
    super.initState();
    _descriptionController = TextEditingController(
      text: widget.task?.description ?? '',
    );
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _saveTask() async {
    final description = _descriptionController.text.trim();
    if (description.isEmpty || _isSaving) return;

    setState(() => _isSaving = true);
    try {
      if (widget.isEditing) {
        await TaskStore.instance.updateTask(
          widget.task!,
          description: description,
        );
        if (mounted) {
          Navigator.of(context).pop();
        }
        return;
      }

      await TaskStore.instance.addTask(
        description: description,
        date: widget.selectedDate,
      );

      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (error) {
      if (mounted) {
        showAppSnackBar(context, firebaseErrorMessage(error));
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final canSave = _descriptionController.text.trim().isNotEmpty && !_isSaving;

    return PlanejaScaffold(
      showBackButton: true,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          children: [
            const SizedBox(height: 24),
            PlanejaHeader(subtitle: _formattedDate),
            const SizedBox(height: 32),
            Expanded(
              child: PlanejaCard(
                padding: const EdgeInsets.all(16),
                child: PlanejaTextField(
                  label: '',
                  showLabel: false,
                  controller: _descriptionController,
                  expands: true,
                  hintText: 'Escreva aqui',
                  onChanged: (_) => setState(() {}),
                ),
              ),
            ),
            const SizedBox(height: 28),
            PlanejaButton(
              label: _isSaving
                  ? 'Salvando...'
                  : widget.isEditing
                      ? 'Salvar alterações'
                      : 'Adicionar tarefa',
              onPressed: canSave ? _saveTask : null,
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
