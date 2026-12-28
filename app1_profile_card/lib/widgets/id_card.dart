import 'package:flutter/material.dart';

import '../models/student.dart';

class IdCard extends StatelessWidget {
  const IdCard({super.key, required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF283593), Color(0xFF5E35B1)],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x40283593),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.school, color: Colors.white),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  student.university,
                  style: text.titleSmall?.copyWith(color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: CircleAvatar(
              radius: 52,
              backgroundColor: const Color(0xFFE8EAF6),
              child: Text(
                student.initials,
                style: text.headlineLarge?.copyWith(
                  color: const Color(0xFF283593),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            student.name,
            textAlign: TextAlign.center,
            style: text.headlineSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          const Divider(color: Colors.white30),
          _field(context, 'MATRIC NO.', student.matricNo),
          _field(context, 'DEPARTMENT', student.department),
          _field(context, 'LEVEL', student.level),
        ],
      ),
    );
  }

  Widget _field(BuildContext context, String label, String value) {
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: text.labelSmall?.copyWith(color: Colors.white70),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: text.bodyMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
