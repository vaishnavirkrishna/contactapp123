import 'package:flutter/material.dart';
import 'package:phonebook/App/contacts/model/contactModel.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

class ContactProvider with ChangeNotifier {
  final SupabaseClient _supabase = Supabase.instance.client;
  List<Contact> _contacts = [];
  bool _isLoading = false;
  String? _error;

  List<Contact> get contacts => _contacts;
  bool get isLoading => _isLoading;
  String? get error => _error;

  List<Contact> get favorites => _contacts.where((c) => c.isFavorite).toList();

  Future<void> fetchContacts() async {
    try {
      _isLoading = true;
      notifyListeners();

      final response = await _supabase
          .from('contacts')
          .select()
          .eq('user_id', _supabase.auth.currentUser!.id)
          .order('created_at', ascending: false);

      _contacts = (response as List).map((e) => Contact.fromMap(e)).toList();
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addContact(Contact contact) async {
    try {
      _isLoading = true;
      notifyListeners();

      await _supabase.from('contacts').insert(contact.toMap());
      await fetchContacts();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateContact(Contact contact) async {
    try {
      _isLoading = true;
      notifyListeners();

      await _supabase
          .from('contacts')
          .update(contact.toMap())
          .eq('id', contact.id);
      await fetchContacts();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteContact(String id) async {
    try {
      _isLoading = true;
      notifyListeners();

      await _supabase.from('contacts').delete().eq('id', id);
      await fetchContacts();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleFavorite(Contact contact) async {
    try {
      final updated = contact.copyWith(isFavorite: !contact.isFavorite);
      await updateContact(updated);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  List<Contact> searchContacts(String query) {
    if (query.isEmpty) return _contacts;
    return _contacts
        .where((contact) =>
            contact.name.toLowerCase().contains(query.toLowerCase()) ||
            contact.phone.contains(query))
        .toList();
  }
}