import 'package:flutter_mobile/features/discover/data/saved_destinations_store.dart';

class MemorySavedDestinationsStore implements SavedDestinationsStore {
  List<String> ids = [];
  bool failRead = false;
  bool failWrite = false;
  int writes = 0;

  @override
  Future<List<String>> read() async {
    if (failRead) throw Exception('Read failed');
    return [...ids];
  }

  @override
  Future<void> write(List<String> ids) async {
    if (failWrite) throw Exception('Write failed');
    writes++;
    this.ids = [...ids];
  }
}
