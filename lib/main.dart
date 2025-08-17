import 'package:flutter/material.dart';
import 'package:phonebook/App/app.dart';
import 'package:phonebook/App/contacts/controller/contactProvider.dart';
import 'package:phonebook/Auth/authprovider.dart';
import 'package:phonebook/settings/controller/settingsprovider.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Supabase.initialize(
    url: 'https://xgiqhkmeuhzsuqerbfir.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InhnaXFoa21ldWh6c3VxZXJiZmlyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTUyMzUxMTIsImV4cCI6MjA3MDgxMTExMn0.x34-YOxCGPNO6hRzDw6wgrfzfLgc3FoIjHSAZlgWrRY',
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ContactProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
      ],
      child: const App(),
    ),
  );
}