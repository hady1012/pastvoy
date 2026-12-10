import 'dart:convert';

import 'package:flutter/widgets.dart';

import '../../../core/storage/key_value_store.dart';

/// Keeps the last few destinations the user opened, newest first.
class RecentlyViewedController extends ChangeNotifier {
  RecentlyViewedController(this._store);

  static const storageKey = 'pastvoy.recently_viewed_v1';
  static const maxItems = 5;

  final KeyValueStore _store;
  List<String> _ids = const [];
  bool _disposed = false;

  List<String> get ids => _ids;

  Future<void> load() async {
    try {
      final raw = await _store.read(storageKey);
      _ids = raw == null ? const [] : _decode(raw);
    } on Exception {
      _ids = const [];
    }
    if (!_disposed) notifyListeners();
  }

  /// Moves [destinationId] to the front, removing duplicates and trimming the
  /// list to [maxItems]. The in-memory list updates even if saving fails, so
  /// the current session still shows the visit.
  Future<void> record(String destinationId) async {
    if (_ids.isNotEmpty && _ids.first == destinationId) return;
    final next = [
      destinationId,
      ..._ids.where((id) => id != destinationId),
    ].take(maxItems).toList();
    _ids = List.unmodifiable(next);
    if (!_disposed) notifyListeners();
    try {
      await _store.write(storageKey, jsonEncode(next));
    } on Exception {
      // Keep the in-memory history; persistence is best effort.
    }
  }

  Future<bool> clear() async {
    try {
      await _store.write(storageKey, null);
    } on Exception {
      return false;
    }
    _ids = const [];
    if (!_disposed) notifyListeners();
    return true;
  }

  static List<String> _decode(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      return List.unmodifiable(
        decoded.whereType<String>().toSet().take(maxItems),
      );
    } on FormatException {
      return const [];
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

class RecentlyViewedScope extends InheritedNotifier<RecentlyViewedController> {
  const RecentlyViewedScope({
    required RecentlyViewedController controller,
    required super.child,
    super.key,
  }) : super(notifier: controller);

  static RecentlyViewedController? maybeOf(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<RecentlyViewedScope>()
      ?.notifier;
}

/// Records a destination visit once, after the first frame of its screen.
class RecordRecentVisit extends StatefulWidget {
  const RecordRecentVisit({
    required this.destinationId,
    required this.child,
    super.key,
  });

  final String destinationId;
  final Widget child;

  @override
  State<RecordRecentVisit> createState() => _RecordRecentVisitState();
}

class _RecordRecentVisitState extends State<RecordRecentVisit> {
  bool _recorded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_recorded) return;
    _recorded = true;
    final controller = context
        .getInheritedWidgetOfExactType<RecentlyViewedScope>()
        ?.notifier;
    if (controller == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.record(widget.destinationId);
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
