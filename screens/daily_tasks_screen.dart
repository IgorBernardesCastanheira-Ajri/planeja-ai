import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/task.dart';
import '../services/task_store.dart';
import '../services/auth_service.dart';
import '../theme/app_colors.dart';
import '../utils/firebase_errors.dart';
import '../widgets/app_feedback.dart';
import '../widgets/planeja_button.dart';
import '../widgets/planeja_scaffold.dart';
import '../widgets/planeja_text_field.dart';
import '../widgets/task_list_item.dart';
import 'task_description_screen.dart';

class DailyTasksScreen extends StatefulWidget {
  const DailyTasksScreen({
    super.key,
    this.selectedDate,
  });

  final DateTime? selectedDate;

  @override
  State<DailyTasksScreen> createState() => _DailyTasksScreenState();
}

class _DailyTasksScreenState extends State<DailyTasksScreen> {
  late DateTime _viewDate;

  @override
  void initState() {
    super.initState();
    _viewDate = _normalizeDate(widget.selectedDate ?? DateTime.now());
  }

  DateTime _normalizeDate(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  String get _formattedDate {
    final day = _viewDate.day.toString().padLeft(2, '0');
    final month = _viewDate.month.toString().padLeft(2, '0');
    return 'Dia $day/$month/${_viewDate.year}';
  }

  void _openCreateTask() {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) {
          return TaskDescriptionScreen(selectedDate: _viewDate);
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.08),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            )),
            child: FadeTransition(opacity: animation, child: child),
          );
        },
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  Future<void> _toggleCompleted(Task task) async {
    try {
      await TaskStore.instance.toggleCompleted(task);
    } catch (error) {
      if (mounted) {
        showAppSnackBar(context, firebaseErrorMessage(error));
      }
    }
  }

  Future<void> _signOut() async {
    await AuthService.instance.signOut();
    if (!mounted) return;
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  void _openEditTask(Task task) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) {
          return TaskDescriptionScreen(
            selectedDate: task.date,
            task: task,
          );
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.08),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            )),
            child: FadeTransition(opacity: animation, child: child),
          );
        },
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PlanejaScaffold(
      showBackButton: true,
      body: ListenableBuilder(
        listenable: TaskStore.instance,
        builder: (context, _) {
          final tasks = TaskStore.instance.tasksForDate(_viewDate);
          final completedTasks =
              tasks.where((task) => task.isCompleted).toList();
          final inProgressTasks =
              tasks.where((task) => !task.isCompleted).toList();

          final isLoading = TaskStore.instance.isLoading;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              children: [
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Spacer(),
                    IconButton(
                      onPressed: _signOut,
                      tooltip: 'Sair',
                      icon: const Icon(
                        Icons.logout_rounded,
                        color: AppColors.lightGrey,
                      ),
                    ),
                  ],
                ),
                PlanejaHeader(subtitle: _formattedDate),
                const SizedBox(height: 32),
                Expanded(
                  child: isLoading
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: AppColors.vibrantPurpleLight,
                          ),
                        )
                      : PlanejaCard(
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _TaskSection(
                                  title: 'Tarefas concluídas',
                                  icon: Icons.check_circle_outline_rounded,
                                  iconColor: const Color(0xFF6EE7A0),
                                  tasks: completedTasks,
                                  onToggleCompleted: _toggleCompleted,
                                  onEdit: _openEditTask,
                                ),
                                const SizedBox(height: 24),
                                Container(
                                  height: 1,
                                  color: AppColors.black.withValues(alpha: 0.5),
                                ),
                                const SizedBox(height: 24),
                                _TaskSection(
                                  title: 'Tarefas em andamento',
                                  icon: Icons.pending_outlined,
                                  iconColor: AppColors.vibrantPurpleLight,
                                  tasks: inProgressTasks,
                                  onToggleCompleted: _toggleCompleted,
                                  onEdit: _openEditTask,
                                ),
                              ],
                            ),
                          ),
                        ),
                ),
                const SizedBox(height: 28),
                PlanejaButton(
                  label: 'Criar nova tarefa',
                  onPressed: _openCreateTask,
                ),
                const SizedBox(height: 32),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _TaskSection extends StatelessWidget {
  const _TaskSection({
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.tasks,
    required this.onToggleCompleted,
    required this.onEdit,
  });

  final String title;
  final IconData icon;
  final Color iconColor;
  final List<Task> tasks;
  final ValueChanged<Task> onToggleCompleted;
  final ValueChanged<Task> onEdit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: iconColor, size: 22),
            const SizedBox(width: 10),
            Text(
              title,
              style: GoogleFonts.outfit(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColors.white,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (tasks.isEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              'Nenhuma tarefa',
              style: GoogleFonts.outfit(
                fontSize: 14,
                color: AppColors.lightGrey.withValues(alpha: 0.6),
                fontStyle: FontStyle.italic,
              ),
            ),
          )
        else
          ...tasks.map(
            (task) => TaskListItem(
              task: task,
              onToggleCompleted: () => onToggleCompleted(task),
              onEdit: () => onEdit(task),
            ),
          ),
      ],
    );
  }
}
