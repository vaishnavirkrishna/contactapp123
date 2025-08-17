import 'package:flutter/material.dart';
import 'package:phonebook/App/contacts/View/contactdetail.dart';
import 'package:phonebook/App/contacts/View/contacteditscreen.dart';
import 'package:phonebook/App/contacts/controller/contactProvider.dart';

import 'package:phonebook/settings/controller/settingsprovider.dart';
import 'package:phonebook/widgets/contactCard.dart';
import 'package:phonebook/widgets/contactsearch.dart';

import 'package:provider/provider.dart';

class ContactListScreen extends StatefulWidget {
  const ContactListScreen({super.key});

  @override
  State<ContactListScreen> createState() => _ContactListScreenState();
}

class _ContactListScreenState extends State<ContactListScreen> {
 @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final contactProvider = Provider.of<ContactProvider>(context, listen: false);
      contactProvider.fetchContacts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final contactProvider = Provider.of<ContactProvider>(context);
    final settingsProvider = Provider.of<SettingsProvider>(context);

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Contacts',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        elevation: 2,
        backgroundColor: Theme.of(context).primaryColor, 
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        actions: [
          IconButton(
            tooltip: 'Search Contacts',
            icon: const Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: ContactSearchDelegate(contactProvider.contacts),
              );
            },
          ),

          IconButton(
            tooltip: settingsProvider.isDarkMode ? 'Light Mode' : 'Dark Mode',
            icon: AnimatedCrossFade(
              firstChild: const Icon(Icons.light_mode),
              secondChild: const Icon(Icons.dark_mode),
              crossFadeState: settingsProvider.isDarkMode
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 300),
            ),
            onPressed: () {
              settingsProvider.toggleTheme();
            },
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: settingsProvider.isDarkMode
                ? [Colors.grey[900]!, Colors.grey[850]!]
                : [Colors.grey[100]!, Colors.white],
          ),
        ),
        child: contactProvider.isLoading
            ? const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.blueAccent),
                ),
              )
            : contactProvider.contacts.isEmpty
            ? Center(
                child: Text(
                  'No contacts yet',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.grey[600],
                    fontSize: 18,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              )
            : RefreshIndicator(
                color: Colors.blueAccent,
                backgroundColor: Theme.of(context).cardColor,
                onRefresh: () => contactProvider.fetchContacts(),
                child: CustomScrollView(
                  slivers: [
                    if (contactProvider.favorites.isNotEmpty)
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                          child: Text(
                            'Favorites',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.primary, 
                                ),
                          ),
                        ),
                      ),
                    if (contactProvider.favorites.isNotEmpty)
                      SliverList(
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final contact = contactProvider.favorites[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            child: ContactCard(
                              contact: contact,
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      ContactDetailScreen(contact: contact),
                                ),
                              ),
                            ),
                          );
                        }, childCount: contactProvider.favorites.length),
                      ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                        child: Text(
                          'All Contacts',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                        ),
                      ),
                    ),
                    SliverList(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        final contact = contactProvider.contacts[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          child: ContactCard(
                            contact: contact,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    ContactDetailScreen(contact: contact),
                              ),
                            ),
                          ),
                        );
                      }, childCount: contactProvider.contacts.length),
                    ),
                  ],
                ),
              ),
      ),
  
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ContactEditScreen()),
          );
        },
        backgroundColor:  Theme.of(context).colorScheme.secondary,
        elevation: 6,
        child: const Icon(Icons.add, size: 28, color: Colors.white),
     
        heroTag: 'add_contact',
        tooltip: 'Add Contact',
      ),
    );
  }
}
