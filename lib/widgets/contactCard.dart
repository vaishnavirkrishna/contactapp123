import 'package:flutter/material.dart';
import 'package:phonebook/App/contacts/controller/contactProvider.dart';
import 'package:phonebook/App/contacts/model/contactModel.dart';
import 'package:phonebook/widgets/avatar.dart';

import 'package:provider/provider.dart';

class ContactCard extends StatelessWidget {
  final Contact contact;
  final VoidCallback onTap;

  const ContactCard({
    super.key,
    required this.contact,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final contactProvider = Provider.of<ContactProvider>(context, listen: false);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              InitialsAvatar(name: contact.name),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      contact.name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(contact.phone),
                  ]),
              ),
              IconButton(
                icon: Icon(
                  contact.isFavorite ? Icons.star : Icons.star_border,
                  color: contact.isFavorite ? Colors.amber : null,
                ),
                onPressed: () {
                  contactProvider.toggleFavorite(contact);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}