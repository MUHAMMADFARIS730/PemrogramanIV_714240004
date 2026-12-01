import 'package:flutter/material.dart';

import 'user.dart';

/// Displays the result of an HTTP PUT user update in a styled card.
class UserUpdateCard extends StatelessWidget {
  final UserUpdate usrUpdate;

  const UserUpdateCard({super.key, required this.usrUpdate});

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 85,
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(child: Text(': $value')),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      width: 400,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.orange[100],
        border: Border.all(color: Colors.orange),
      ),
      child: Column(
        children: [
          _buildInfoRow('Name', usrUpdate.name),
          _buildInfoRow('Job', usrUpdate.job),
          _buildInfoRow('Updated At', usrUpdate.updatedAt ?? '-'),
        ],
      ),
    );
  }
}