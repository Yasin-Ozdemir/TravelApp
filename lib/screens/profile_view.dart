import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:travel_app/companents/language_dropdown_button.dart';
import 'package:travel_app/companents/logout_button.dart';
import 'package:travel_app/models/user_singleton.dart';
import 'package:travel_app/providers/auth_provider.dart';
import 'package:travel_app/l10n/app_localizations.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileviewState();
}

class _ProfileviewState extends State<ProfileView> {
  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.profile, style: Theme.of(context).textTheme.headlineLarge),
      ),

      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          height: 370,

          child: Card(
            elevation: 10,

            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),

              child: Column(
                spacing: 8,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    UserSingleton.instance.fullName ?? AppLocalizations.of(context)!.unknown,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  Divider(),
                  
                  Text(AppLocalizations.of(context)!.createdAtDate + ": " + UserSingleton.instance.createdDate.toString().substring(0,10), 
                  style: Theme.of(context).textTheme.titleMedium),
                  Divider(),

                  Text(AppLocalizations.of(context)!.lastLoginDate + ": "+
                    UserSingleton.instance.lastSignInDate.toString().substring(0,10),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Divider(),

                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0),
                    child: LanguageDropdownButton(),
                  ),
                  
                  LogoutButton(authProvider: authProvider),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
