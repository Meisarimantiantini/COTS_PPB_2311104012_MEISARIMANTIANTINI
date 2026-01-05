import 'package:flutter/material.dart';
import '../../design_system/colors.dart';
import '../../design_system/typography.dart';
import '../../design_system/spacing.dart';

class ListTaskPage extends StatelessWidget {
  const ListTaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.m),
          child: Column(
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Daftar Tugas',
                      style: AppText.title.copyWith(fontSize: 20),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/add'),
                    child: Text(
                      'Tambah',
                      style: AppText.body.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppSpacing.l),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    icon: Icon(Icons.search),
                    hintText: 'Cari tugas...',
                    border: InputBorder.none,
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.l),

              Expanded(
                child: ListView(
                  children: [
                    _taskCard(
                      context,
                      title: 'Tugas UI',
                      subject: 'Mobile Programming',
                      deadline: '30 September 2024',
                      status: 'On Going',
                    ),
                    _taskCard(
                      context,
                      title: 'Tugas Database',
                      subject: 'Basis Data',
                      deadline: '25 September 2024',
                      status: 'Selesai',
                    ),
                    _taskCard(
                      context,
                      title: 'Tugas Jaringan',
                      subject: 'Jaringan Komputer',
                      deadline: '28 September 2024',
                      status: 'On Going',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _taskCard(
    BuildContext context, {
    required String title,
    required String subject,
    required String deadline,
    required String status,
  }) {
    final bool isDone = status == 'Selesai';

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () => Navigator.pushNamed(context, '/detail'),
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.m),
        padding: const EdgeInsets.all(AppSpacing.m),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppText.section),
                  const SizedBox(height: 6),
                  Text(
                    subject,
                    style: AppText.body.copyWith(color: AppColors.muted),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Deadline: $deadline',
                    style: AppText.body.copyWith(color: AppColors.muted),
                  ),
                ],
              ),
            ),

            Column(
              children: [
                _statusBadge(status, isDone),
                const SizedBox(height: 8),
                const Icon(
                  Icons.chevron_right,
                  color: AppColors.muted,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget _statusBadge(String text, bool isDone) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isDone
            ? Colors.green.withOpacity(0.15)
            : AppColors.primary.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: AppText.body.copyWith(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: isDone ? Colors.green : AppColors.primary,
        ),
      ),
    );
  }
}
