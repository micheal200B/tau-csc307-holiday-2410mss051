import 'package:flutter/material.dart';

import '../models/student.dart';
import 'section_card.dart';

class ContactList extends StatelessWidget {
  const ContactList({super.key, required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: 'Contacts',
      child: Column(
        children: [
          _tile(context, Icons.email_outlined, 'Email', student.email),
          _tile(context, Icons.phone_outlined, 'Phone', student.phone),
          _tile(context, Icons.location_on_outlined, 'Address',
              student.address),
          _tile(context, Icons.code, 'GitHub', student.github),
        ],
      ),
    );
  }

  Widget _tile(
      BuildContext context, IconData icon, String label, String value) {
    final colors = Theme.of(context).colorScheme;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: colors.primaryContainer,
        child: Icon(icon, color: colors.onPrimaryContainer),
      ),
      title: Text(label, style: Theme.of(context).textTheme.labelMedium),
      subtitle: Text(value, style: Theme.of(context).textTheme.bodyLarge),
    );
  }
}
