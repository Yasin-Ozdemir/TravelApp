import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:travel_app/models/travel_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class  TravelService {

  final String favoriteKey = "favorite_ids";

  Future<List<Travel>> getTravels() async {
    final response = await rootBundle.loadString('assets/travels.json');

    final dataList = jsonDecode(response) as List;

    var travels = dataList.map((json) => Travel.fromJson(json)).toList();
    final favoriteIds = await getFavoriteIds();

    if (!favoriteIds.isEmpty) {
      travels = travels.map((travel) {
        return travel..isFavorite = favoriteIds.contains(travel.id);
      }).toList();
    }
    return travels;
  }

  Future<void> saveFavorites(List <String> favoriteIds) async {
   final instance =  await SharedPreferences.getInstance();
   instance.setStringList(favoriteKey, favoriteIds);
  }

  Future<List<String>> getFavoriteIds() async {
    final instance = await SharedPreferences.getInstance();
    return instance.getStringList(favoriteKey) ?? [];
  }
}