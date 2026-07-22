import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MostRecentProvider extends ChangeNotifier {
  List<int> mostRecentList = [];

  void readMostRecent() async {
    var sharedPrefs = await SharedPreferences.getInstance();
    // todo : List<String> => List<int>
    List<String> mostRecentListAsList =
        sharedPrefs.getStringList('most_recent') ?? [];
    mostRecentList = mostRecentListAsList
        .map((element) => int.parse(element))
        .toList();
    notifyListeners();
  }
}
