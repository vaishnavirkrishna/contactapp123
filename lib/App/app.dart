import 'package:flutter/material.dart';
import 'package:phonebook/App/router.dart';
import 'package:phonebook/App/theme.dart';
import 'package:phonebook/Auth/authprovider.dart';
import 'package:phonebook/Auth/loginscreen.dart';
import 'package:phonebook/settings/controller/settingsprovider.dart';

import 'package:provider/provider.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsProvider = Provider.of<SettingsProvider>(context);
    
    return MaterialApp(
      title: 'Phone Book',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: settingsProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      onGenerateRoute: RouterGenerator.generateRoute,
      builder: (context, child) {
        return Consumer<AuthProvider>(
          builder: (context, authProvider, _) {
            return Navigator(
              onGenerateRoute: (settings) {
                if (authProvider.isAuthenticated) {
                  return MaterialPageRoute(
                    builder: (context) => child!,
                  );
                } else {
                  return MaterialPageRoute(
                    builder: (context) =>  LoginScreen(),
                  );
                }
              },
            );
          },
        );
      },
    );
  }
}