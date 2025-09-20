import 'package:flutter/material.dart';

import '../../domain/contract_enum.dart';

class ContactItem extends StatelessWidget {
  final ContactType contact;

  const ContactItem({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header row (Avatar + Name + Arrow)
          Row(
            children: [
              CircleAvatar(
                backgroundColor: contact.color,
                child: Text(
                  contact.name[0].toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  contact.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.black,
                    decoration: TextDecoration.none, // bỏ underline
                  ),
                ),
              ),
              Icon(Icons.chevron_right, color: contact.color),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              const Icon(Icons.phone, size: 16, color: Colors.grey),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  contact.phone,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 14,
                    decoration: TextDecoration.none, // bỏ underline
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              const Icon(Icons.email, size: 16, color: Colors.grey),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  contact.email,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 14,
                    decoration: TextDecoration.none, // bỏ underline
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Created at: ${contact.createdAt}",
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 14,
                    decoration: TextDecoration.none, // bỏ underline
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
