import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import '../widgets/planeja_button.dart';
import '../widgets/planeja_scaffold.dart';
import '../widgets/planeja_text_field.dart';
import 'daily_tasks_screen.dart';

class CreateTaskCalendarScreen extends StatefulWidget {
  const CreateTaskCalendarScreen({super.key});

  @override
  State<CreateTaskCalendarScreen> createState() =>
      _CreateTaskCalendarScreenState();
}

class _CreateTaskCalendarScreenState extends State<CreateTaskCalendarScreen> {
  late DateTime _focusedMonth;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _focusedMonth = DateTime(now.year, now.month);
    _selectedDate = now;
  }

  void _previousMonth() {
    setState(() {
      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month - 1);
    });
  }

  void _nextMonth() {
    setState(() {
      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1);
    });
  }

  void _selectDate(DateTime date) {
    setState(() => _selectedDate = date);
  }

  void _confirmDate() {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => DailyTasksScreen(
          selectedDate: _selectedDate,
        ),
        transitionsBuilder: (_, animation, __, child) {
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
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          children: [
            const SizedBox(height: 24),
            const PlanejaHeader(),
            const SizedBox(height: 28),
            Expanded(
              child: PlanejaCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      'Calendário',
                      style: GoogleFonts.outfit(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: _CalendarWidget(
                        focusedMonth: _focusedMonth,
                        selectedDate: _selectedDate,
                        onPreviousMonth: _previousMonth,
                        onNextMonth: _nextMonth,
                        onDateSelected: _selectDate,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 28),
            PlanejaButton(
              label: 'Selecionar data',
              onPressed: _confirmDate,
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _CalendarWidget extends StatelessWidget {
  const _CalendarWidget({
    required this.focusedMonth,
    required this.selectedDate,
    required this.onPreviousMonth,
    required this.onNextMonth,
    required this.onDateSelected,
  });

  final DateTime focusedMonth;
  final DateTime selectedDate;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;
  final ValueChanged<DateTime> onDateSelected;

  static const _weekdays = ['Dom', 'Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb'];
  static const _months = [
    'Janeiro', 'Fevereiro', 'Março', 'Abril', 'Maio', 'Junho',
    'Julho', 'Agosto', 'Setembro', 'Outubro', 'Novembro', 'Dezembro',
  ];

  List<DateTime?> _buildDays() {
    final firstDay = DateTime(focusedMonth.year, focusedMonth.month, 1);
    final lastDay = DateTime(focusedMonth.year, focusedMonth.month + 1, 0);
    final leadingEmpty = firstDay.weekday % 7;
    final days = <DateTime?>[];

    for (var i = 0; i < leadingEmpty; i++) {
      days.add(null);
    }
    for (var day = 1; day <= lastDay.day; day++) {
      days.add(DateTime(focusedMonth.year, focusedMonth.month, day));
    }
    return days;
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  @override
  Widget build(BuildContext context) {
    final days = _buildDays();
    final today = DateTime.now();

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _NavButton(icon: Icons.chevron_left_rounded, onTap: onPreviousMonth),
            Text(
              '${_months[focusedMonth.month - 1]} ${focusedMonth.year}',
              style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.white,
              ),
            ),
            _NavButton(icon: Icons.chevron_right_rounded, onTap: onNextMonth),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: _weekdays
              .map(
                (day) => Expanded(
                  child: Center(
                    child: Text(
                      day,
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.lightGrey,
                      ),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 6,
              crossAxisSpacing: 6,
            ),
            itemCount: days.length,
            itemBuilder: (context, index) {
              final date = days[index];
              if (date == null) return const SizedBox.shrink();

              final isSelected = _isSameDay(date, selectedDate);
              final isToday = _isSameDay(date, today);

              return GestureDetector(
                onTap: () => onDateSelected(date),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    gradient: isSelected ? AppColors.buttonGradient : null,
                    color: isSelected
                        ? null
                        : isToday
                            ? AppColors.darkPurpleLight.withValues(alpha: 0.5)
                            : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    border: isToday && !isSelected
                        ? Border.all(color: AppColors.vibrantPurple, width: 1.5)
                        : null,
                  ),
                  child: Center(
                    child: Text(
                      '${date.day}',
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                        color: isSelected ? AppColors.white : AppColors.lightGrey,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.darkPurpleLight,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.black),
        ),
        child: Icon(icon, color: AppColors.white, size: 22),
      ),
    );
  }
}
