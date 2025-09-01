import 'package:flutter/material.dart';
import 'package:travel_app/l10n/app_localizations.dart';
import 'package:travel_app/models/travel_model.dart';

class TravelGridCell extends StatelessWidget {
  const TravelGridCell({required this.travel});

  final Travel travel;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          spacing: 7,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              travel.title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
              maxLines: 2,
            ),

            Text(
              "${travel.country}, ${travel.region}",
              style: Theme.of(context).textTheme.titleSmall?.copyWith(color: Color.fromRGBO(255, 240, 255, 0.7)),
            ),

            Text(
              "${AppLocalizations.of(context)!.category}: ${travel.category}",
              style: Theme.of(context).textTheme.titleSmall?.copyWith(color: Color.fromRGBO(255, 240, 255, 0.7)),       
            ),
          ],
        ),
      ),
    );
  }
}