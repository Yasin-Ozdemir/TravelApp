import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:travel_app/models/travel_model.dart';
import 'package:travel_app/l10n/app_localizations.dart';
import 'package:travel_app/providers/travel_provider.dart';

class TravelDetailView extends StatefulWidget {
  final Travel travel;
  const TravelDetailView({super.key, required this.travel});

  @override
  State<TravelDetailView> createState() => _TravelDetailViewState();
}

class _TravelDetailViewState extends State<TravelDetailView> {
  @override
  Widget build(BuildContext context) {
    final travel = widget.travel;
    return Scaffold(
      appBar: AppBar(
        actions: [
          Consumer<TravelProvider>(
            builder: (context, travelProvider, _) {
              return IconButton(
                onPressed: () {
                  travelProvider.toggleFavorite(travel.id);
                },
                icon: Icon(travel.isFavorite ? Icons.favorite : Icons.favorite_border, color: Colors.red),
              );
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          spacing: 50,
          children: [
            SizedBox(height: 100),
            _firstSection(travel: travel),
            _secondSection(travel: travel),
          ],
        ),
      ),
    );
  }
}

class _secondSection extends StatelessWidget {
  const _secondSection({
    required this.travel,
  });

  final Travel travel;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 20,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 15,
              children: [
                Icon(Icons.calendar_today, size: 25),
                Text(
                  "${AppLocalizations.of(context)!.startDate}: ${travel.startDate}\n${AppLocalizations.of(context)!.endDate}: ${travel.endDate}",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            Divider(),
            Text(
              "${AppLocalizations.of(context)!.description}",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(travel.description, style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}

class _firstSection extends StatelessWidget {
  const _firstSection({
    required this.travel,
  });

  final Travel travel;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 20,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          spacing: 2,
          children: [
            Text(travel.title, style: Theme.of(context).textTheme.headlineSmall),
            Divider(),
            Text(
              "${AppLocalizations.of(context)!.country}: ${travel.country}",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Divider(),
            Text(
              "${AppLocalizations.of(context)!.region}: ${travel.region}",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Divider(),
            Text(
              "${AppLocalizations.of(context)!.category}: ${travel.category}",
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ],
        ),
      ),
    );
  }
}
