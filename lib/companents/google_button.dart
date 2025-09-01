import 'package:flutter/material.dart';
import 'package:travel_app/l10n/app_localizations.dart';
import 'package:travel_app/providers/auth_provider.dart';

class GoogleButton extends StatelessWidget {
  const GoogleButton({
    required this.authProvider,
  });

  final AuthProvider authProvider;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      child: ElevatedButton.icon(
        onPressed: () {
          authProvider.login();
        },
        label: Text(
          AppLocalizations.of(context)!.loginWithGoogle,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white),
        ),
        icon: Image.asset('assets/images/google_logo.png', height: 30),
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: Colors.blue,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}