import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:travel_app/companents/filter_view.dart';
import 'package:travel_app/companents/travel_grid_cell.dart';
import 'package:travel_app/companents/travel_list_cell.dart';
import 'package:travel_app/providers/travel_provider.dart';
import 'package:travel_app/l10n/app_localizations.dart';
import 'package:travel_app/screens/travel_detail_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  bool _isGrid = false;

  @override
  void initState() {
    super.initState();
    Provider.of<TravelProvider>(context, listen: false).fetchTravels();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.homeTitle, style: Theme.of(context).textTheme.headlineLarge),
        actions: [
          IconButton(
            icon: Icon(_isGrid ? Icons.view_list : Icons.grid_view),
            tooltip: _isGrid ? AppLocalizations.of(context)!.listView : AppLocalizations.of(context)!.gridView,
            onPressed: () {
              setState(() {
                _isGrid = !_isGrid;
              });
            },
          ),
        ],
      ),

      body: Consumer<TravelProvider>(
        builder: (context, travelProvider, _) {
          if (travelProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          return Column(
            children: [
              FilterView(travelProvider: travelProvider),
              Expanded(
                child: travelProvider.filteredTravels.isEmpty
                    ? Center(child: Text(AppLocalizations.of(context)!.noResults))
                    : _isGrid
                    ? _travelGridView(travelProvider: travelProvider)
                    : _travelList(travelProvider: travelProvider),
              ),
            ],
          );
        },
      ),
    );
  }
}


class _travelGridView extends StatelessWidget {
  const _travelGridView({required this.travelProvider});

  final TravelProvider travelProvider;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.55,
        crossAxisSpacing: 4,
        mainAxisSpacing: 15,
      ),
      itemCount: travelProvider.filteredTravels.length,
      itemBuilder: (context, index) {
        final travel = travelProvider.filteredTravels[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => TravelDetailView(travel: travel)));
          },
          child: TravelGridCell(travel: travel),
        );
      },
    );
  }
}


class _travelList extends StatelessWidget {
  const _travelList({required this.travelProvider});

  final TravelProvider travelProvider;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: travelProvider.filteredTravels.isEmpty
          ? Center(child: Text(AppLocalizations.of(context)!.noResults))
          : ListView.builder(
              itemCount: travelProvider.filteredTravels.length,
              itemBuilder: (context, index) {
                final travel = travelProvider.filteredTravels[index];
                return TravelListCell(travel: travel, travelProvider: travelProvider);
              },
            ),
    );
  }
}
