import 'package:flutter/material.dart';
import 'package:phonebook/App/contacts/View/contactdetail.dart';
import 'package:phonebook/App/contacts/View/contacteditscreen.dart';
import 'package:phonebook/App/contacts/View/contactlistscreen.dart';
import 'package:phonebook/App/contacts/model/contactModel.dart';
import 'package:phonebook/Auth/loginscreen.dart';
import 'package:phonebook/Auth/registerScreen.dart';


class RouterGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const ContactListScreen());
      case '/login':
        return MaterialPageRoute(builder: (_) => LoginScreen());
      case '/register':
        return MaterialPageRoute(builder: (_) => RegisterScreen());
      case '/contact/detail':
        final contact = settings.arguments as Contact;
        return MaterialPageRoute(
          builder: (_) => ContactDetailScreen(contact: contact),
        );
      case '/contact/edit':
        final contact = settings.arguments as Contact?;
        return MaterialPageRoute(
          builder: (_) => ContactEditScreen(contact: contact),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}