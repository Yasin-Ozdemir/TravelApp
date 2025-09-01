import 'package:flutter/material.dart';
import 'package:travel_app/l10n/app_localizations.dart';
import 'package:travel_app/providers/travel_provider.dart';

class FilterView extends StatelessWidget {
  final TravelProvider travelProvider;

  const FilterView({required this.travelProvider});

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: Text(AppLocalizations.of(context)!.filter , 
      style: Theme.of(context).textTheme.titleMedium),
      leading:  Icon(Icons.filter_alt ),
      showTrailingIcon: false,
     
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: _filterItems(travelProvider: travelProvider),
        ),
      ],
    );
  }
}

class _filterItems extends StatelessWidget {
  final TravelProvider travelProvider;

  const _filterItems({required this.travelProvider});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          spacing: 60,
          children: [
            Expanded(
              child: _countryFilterView(travelProvider: travelProvider),
            ),
            Expanded(
              child: _regionFilterView(travelProvider: travelProvider),
            ),
          ],
        ),

        Row(
          spacing: 6,
          children: [
            Expanded(
              flex: 100,
              child: _categoryFilterView(travelProvider: travelProvider),
            ),
            Expanded(
              flex: 141,
              child: _dateFilterView(travelProvider: travelProvider),
            ),
          ],
        ),

        if (travelProvider.filter.country != null ||
            travelProvider.filter.region != null ||
            travelProvider.filter.category != null ||
            travelProvider.filter.dateRange != null)
          _clearFilterView(travelProvider: travelProvider),
      ],
    );
  }
}

class _countryFilterView extends StatelessWidget {
  const _countryFilterView({
    required this.travelProvider,
  });

  final TravelProvider travelProvider;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      dropdownColor: Color.fromRGBO(14, 4, 23, 1),
      value: travelProvider.filter.country,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: AppLocalizations.of(context)!.country,
        prefixIcon: const Icon(Icons.flag),
      ),
      items: travelProvider.countryOptions
          .map((country) => DropdownMenuItem(value: country, child: Text(country)))
          .toList(),
      onChanged: (val) => travelProvider.setFilter(country: val),
    );
  }
}

class _regionFilterView extends StatelessWidget {
  const _regionFilterView({
    required this.travelProvider,
  });

  final TravelProvider travelProvider;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      dropdownColor: Color.fromRGBO(14, 4, 23, 1),
      value: travelProvider.filter.region,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: AppLocalizations.of(context)!.region,
        prefixIcon: const Icon(Icons.map),
      ),
      items: travelProvider.regionOptions
          .map((region) => DropdownMenuItem(value: region, child: Text(region)))
          .toList(),
      onChanged: (val) => travelProvider.setFilter(region: val),
    );
  }
}

class _categoryFilterView extends StatelessWidget {
  const _categoryFilterView({
    required this.travelProvider,
  });

  final TravelProvider travelProvider;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      dropdownColor: Color.fromRGBO(14, 4, 23, 1),
      value: travelProvider.filter.category,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: AppLocalizations.of(context)!.category,
        prefixIcon: const Icon(Icons.category),
      ),
      items: travelProvider.categoryOptions
          .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
          .toList(),
      onChanged: (val) => travelProvider.setFilter(category: val),
    );
  }
}

class _dateFilterView extends StatelessWidget {
  const _dateFilterView({
    required this.travelProvider,
  });

  final TravelProvider travelProvider;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      style: ButtonStyle(foregroundColor: WidgetStateProperty.all(Color.fromRGBO(255, 240, 255, 1))),
      icon: const Icon(Icons.date_range),
      label: Text(
        travelProvider.filter.dateRange == null
            ? AppLocalizations.of(context)!.dateRange
            : '${travelProvider.filter.dateRange!.start.day}.${travelProvider.filter.dateRange!.start.month}.${travelProvider.filter.dateRange!.start.year} - ${travelProvider.filter.dateRange!.end.day}.${travelProvider.filter.dateRange!.end.month}.${travelProvider.filter.dateRange!.end.year}',
      ),
      onPressed: () async {
        final picked = await showDateRangePicker(
          
          context: context,
         
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
        );
        if (picked != null) {
          travelProvider.setFilter(dateRange: picked);
        }
      },
    );
  }
}

class _clearFilterView extends StatelessWidget {
  const _clearFilterView({
    required this.travelProvider,
  });

  final TravelProvider travelProvider;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton.icon(
        icon: const Icon(Icons.clear),
        label: Text(AppLocalizations.of(context)!.clearFilters),
        style: ButtonStyle(foregroundColor: WidgetStatePropertyAll(Color.fromRGBO(255, 240, 255, 1))),
        onPressed: () {
          travelProvider.clearFilters();
        },
      ),
    );
  }
}
