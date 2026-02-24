import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PreferenceNotifier extends StateNotifier<Map<String, Set<int>>> {
  PreferenceNotifier() : super({"liked": {}, "disliked": {}}) {
    loadData();
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();

    final likedData = prefs.getStringList("liked") ?? [];
    final dislikedData = prefs.getStringList("disliked") ?? [];

    state = {
      "liked": likedData.map(int.parse).toSet(),
      "disliked": dislikedData.map(int.parse).toSet(),
    };
  }

  Future<void> toggleLike(int id) async {
    final liked = {...state["liked"]!};
    final disliked = {...state["disliked"]!};

    liked.add(id);
    disliked.remove(id);

    state = {"liked": liked, "disliked": disliked};

    await saveData();
  }

  Future<void> toggleDislike(int id) async {
    final liked = {...state["liked"]!};
    final disliked = {...state["disliked"]!};

    disliked.add(id);
    liked.remove(id);

    state = {"liked": liked, "disliked": disliked};

    await saveData();
  }

  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();

    prefs.setStringList(
        "liked", state["liked"]!.map((e) => e.toString()).toList());

    prefs.setStringList(
        "disliked", state["disliked"]!.map((e) => e.toString()).toList());
  }
}

final preferenceProvider =
    StateNotifierProvider<PreferenceNotifier, Map<String, Set<int>>>(
        (ref) => PreferenceNotifier());