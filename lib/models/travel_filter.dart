import 'package:flutter/material.dart';
import 'travel_model.dart';

class TravelFilter {
  final String? country;
  final String? region;
  final String? category;
  final DateTimeRange? dateRange;

  const TravelFilter({this.country, this.region, this.category, this.dateRange});

  TravelFilter copyWith({String? country, String? region, String? category, DateTimeRange? dateRange}) {
    return TravelFilter(
      country: country ?? this.country,
      region: region ?? this.region,
      category: category ?? this.category,
      dateRange: dateRange ?? this.dateRange,
    );
  }

  bool matches(Travel travel) {
    return _matchesFilter(country, travel.country) &&
        _matchesFilter(region, travel.region) &&
        _matchesFilter(category, travel.category) &&
        _matchesDateRange(dateRange, travel.startDate, travel.endDate);
  }

  bool _matchesFilter(String? filter, String value) {
    if (filter == null || filter.isEmpty) return true;
    return value.toLowerCase().contains(filter.toLowerCase());
  }

  bool _matchesDateRange(DateTimeRange? range, String startStr, String endStr) {
    if (range == null) return true;
    try {
      final start = DateTime.parse(startStr);
      final end = DateTime.parse(endStr);
      return start.isAfter(range.start.subtract(const Duration(days: 1))) &&
          end.isBefore(range.end.add(const Duration(days: 1)));
    } catch (_) {
      return false;
    }
  }
}
