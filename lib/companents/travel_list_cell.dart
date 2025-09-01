import 'package:flutter/material.dart';
import 'package:travel_app/l10n/app_localizations.dart';
import 'package:travel_app/models/travel_model.dart';
import 'package:travel_app/providers/travel_provider.dart';

class TravelListCell extends StatelessWidget {
  const TravelListCell({required this.travel, required this.travelProvider});

  final Travel travel;
  final TravelProvider travelProvider;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10),
      elevation: 3,
      child: ExpansionTile(
        title: Text(travel.title, style: Theme.of(context).textTheme.titleLarge),
        subtitle: Text(
          "${travel.country}, ${travel.region}, ${travel.category}",
          style: Theme.of(context).textTheme.titleMedium,
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${AppLocalizations.of(context)!.category}: ${travel.category}",
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                Divider(),

                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${AppLocalizations.of(context)!.startDate} : ${travel.startDate}",
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        Text(
                          "${AppLocalizations.of(context)!.endDate} : ${travel.endDate}",
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ],
                    ),
                    Spacer(),
                    IconButton(
                      onPressed: () {
                        travelProvider.toggleFavorite(travel.id);
                      },
                      icon: travel.isFavorite
                          ? const Icon(Icons.favorite, color: Colors.red)
                          : const Icon(Icons.favorite_border),
                      tooltip: travel.isFavorite
                          ? AppLocalizations.of(context)!.favoriteRemove
                          : AppLocalizations.of(context)!.favorite,
                    ),
                  ],
                ),

                Divider(),
                Text(
                  "${AppLocalizations.of(context)!.description} : ${travel.description}",
                  maxLines: 3,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
