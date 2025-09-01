import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:travel_app/providers/locale_provider.dart';

class LanguageDropdownButton extends StatelessWidget {
  const LanguageDropdownButton();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.language),
        const SizedBox(width: 8),
        Consumer<LocaleProvider>(
          builder: (context, localeProvider, _) {
            return DropdownButton<Locale>(
              dropdownColor: Color.fromRGBO(14, 4, 23, 1),
              value: localeProvider.locale,
              items:  [
                DropdownMenuItem(value: Locale('de'), child: Text('Deutsch')),
                DropdownMenuItem(value: Locale('en'), child: Text('English')),
                DropdownMenuItem(value: Locale('tr'), child: Text('Türkçe')),
              ],
              onChanged: (locale) {
                if (locale != null) {
                  localeProvider.changeLocale(locale);
                }
              },
            );
          },
        ),
      ],
    );
  }
}