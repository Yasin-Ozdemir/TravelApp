import 'package:flutter/material.dart';
import 'package:travel_app/models/travel_model.dart';
import 'package:travel_app/models/travel_filter.dart';
import 'package:travel_app/services/travel_service.dart';

class TravelProvider extends ChangeNotifier {
   TravelProvider({required TravelService travelService , required TravelFilter filter}) {
    _travelService = travelService;
    _filter = filter;
  }

  late TravelService _travelService;
  late TravelFilter _filter;

  List<Travel> _travels = [];
  List<Travel> _favoriteTravels = [];
  bool _isLoading = false;
  

   final List<String> countryOptions = ['Almanya', 'İsviçre', 'Avusturya'];
  final List<String> regionOptions = [
    'Hamburg', 'Tirol', 'Steiermark', 'Valais', 'Bern', 'Geneve',
    'Vorarlberg', 'Salzburg', 'Luzern', 'Bayern', 'Sachsen', 'Wien', 'Hessen',
  ];
  final List<String> categoryOptions = [
    'Tarih', 'Kültür', 'Sanat', 'Gastronomi', 'Doğa', 'Festival', 'Macera'
  ];

  List<Travel> get favoriteTravels => _favoriteTravels;
  bool get isLoading => _isLoading;
  TravelFilter get filter => _filter;
  List<Travel> get filteredTravels => _travels.where((travel) => _filter.matches(travel)).toList();

  Future<void> fetchTravels() async {
    _isLoading = true;
    _travels = await _travelService.getTravels();
    fetchFavoriteTravels();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> toggleFavorite(String travelID) async {
    _isLoading = true;
    notifyListeners();
    final index = _travels.indexWhere((travel) => travel.id == travelID);
    if (index != -1) {
      _travels[index].isFavorite = !_travels[index].isFavorite;
      fetchFavoriteTravels();
      final favoriteIds = _travels.where((travel) => travel.isFavorite).map((travel) => travel.id).toList();
      await _travelService.saveFavorites(favoriteIds);
    }
    _isLoading = false;
    notifyListeners();
  }

  void fetchFavoriteTravels() {
    _favoriteTravels = _travels.where((travel) => travel.isFavorite == true).toList();
    notifyListeners();
  }
  
  void setFilter({String? country, String? region, String? category, DateTimeRange? dateRange}) {
    _filter = _filter.copyWith(
      country: country,
      region: region,
      category: category,
      dateRange: dateRange,
    );
    notifyListeners();
  }

  void clearFilters() {
    _filter =  TravelFilter();
    notifyListeners();
  }

}