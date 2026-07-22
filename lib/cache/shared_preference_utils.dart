import 'package:shared_preferences/shared_preferences.dart';

/// write data => save data
void saveLastSuraIndex(int newSuraIndex) async {
  var sharedPrefs = await SharedPreferences.getInstance();
  List<String> mostRecentList = sharedPrefs.getStringList('most_recent') ?? [];
  if (mostRecentList.contains('$newSuraIndex')) {
    mostRecentList.remove('$newSuraIndex');
    mostRecentList.insert(0, '$newSuraIndex');
  } else {
    mostRecentList.insert(0, '$newSuraIndex');
  }
  if (mostRecentList.length > 5) {
    mostRecentList.removeLast();
  }
  sharedPrefs.setStringList('most_recent', mostRecentList);
}

/// read data  => get data
