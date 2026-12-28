import 'package:flutter/material.dart';

import '../data/student_data.dart';
import '../widgets/contact_list.dart';
import '../widgets/id_card.dart';
import '../widgets/section_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.onToggleTheme});

  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    const card = IdCard(student: currentStudent);
    final details = Column(
      children: [
        SectionCard(title: 'About Me', child: Text(currentStudent.bio)),
        const SizedBox(height: 16),
        const ContactList(student: currentStudent),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Digital ID'),
        actions: [
          Icon(isDark ? Icons.dark_mode : Icons.light_mode),
          Switch(value: isDark, onChanged: (_) => onToggleTheme()),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 700;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isWide ? 900 : 480),
                  child: isWide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Expanded(child: card),
                            const SizedBox(width: 20),
                            Expanded(child: details),
                          ],
                        )
                      : Column(
                          children: [
                            card,
                            const SizedBox(height: 16),
                            details,
                          ],
                        ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
