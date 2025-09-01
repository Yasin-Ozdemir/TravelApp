import 'package:flutter/material.dart';
import 'package:travel_app/companents/google_button.dart';
import 'package:travel_app/providers/auth_provider.dart';
import 'package:travel_app/l10n/app_localizations.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key, required this.authProvider});
  final AuthProvider authProvider;

  @override
  State<LoginView> createState() => _LoginviewState();
}

class _LoginviewState extends State<LoginView> {
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      body: Center(
        child: Column(
          spacing: 6,
          children: [
            SizedBox(height: 155),
            Image.asset('assets/images/travel_logo.png', height: 200),
            Text(AppLocalizations.of(context)!.welcome, style: Theme.of(context).textTheme.headlineSmall),
            Text(AppLocalizations.of(context)!.pleaseLogin, style: Theme.of(context).textTheme.titleMedium),
            Padding(
              padding: const EdgeInsets.only(top: 30),
              child: GoogleButton(authProvider: widget.authProvider),
            ),
          ],
        ),
      ),
    );
  }
}