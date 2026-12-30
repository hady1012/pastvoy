import 'package:flutter/material.dart';

import '../../../core/lock/app_lock_controller.dart';
import '../../../l10n/app_localizations.dart';
import '../../my_data/my_data.dart';
import 'tool_page.dart';

/// A checklist with common travel items and the user's own.
class PackingScreen extends StatefulWidget {
  const PackingScreen({required this.data, super.key});

  final MyData data;

  @override
  State<PackingScreen> createState() => _PackingScreenState();
}

class _PackingScreenState extends State<PackingScreen> {
  static const _maxItemLength = 60;

  /// Marks the user's own items, so that one named "water" is not confused
  /// with the built-in item.
  static const _customPrefix = 'custom:';

  final _newItem = TextEditingController();

  @override
  void dispose() {
    _newItem.dispose();
    super.dispose();
  }

  void _save(PackingState state) =>
      reportFailedSave(context, widget.data.packing.save(state));

  /// Adds the typed item, unless it is empty or already in the list.
  void _add() {
    final item = _newItem.text.trim();
    final state = widget.data.packing.value;
    if (item.isEmpty) return;
    _newItem.clear();
    if (state.custom.contains(item)) return;
    _save(PackingState(packed: state.packed, custom: [...state.custom, item]));
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final builtIn = {
      'passport': strings.packPassport,
      'tickets': strings.packTickets,
      'water': strings.packWater,
      'hat': strings.packHat,
      'shoes': strings.packShoes,
      'sunscreen': strings.packSunscreen,
      'charger': strings.packCharger,
      'medicine': strings.packMedicine,
    };
    return ListenableBuilder(
      listenable: widget.data.packing,
      builder: (context, _) {
        final state = widget.data.packing.value;
        final items = {
          ...builtIn,
          for (final item in state.custom) '$_customPrefix$item': item,
        };
        final packed = state.packed.where(items.containsKey).toSet();
        return ToolPage(
          title: strings.packingTitle,
          children: [
            Text(
              strings.packingProgress(packed.length, items.length),
              key: const Key('packing-progress'),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            for (final MapEntry(key: id, value: label) in items.entries)
              CheckboxListTile(
                key: Key('pack-$id'),
                value: packed.contains(id),
                title: Text(label),
                controlAffinity: ListTileControlAffinity.leading,
                secondary: id.startsWith(_customPrefix)
                    ? IconButton(
                        tooltip: strings.removeItem,
                        icon: const Icon(Icons.delete_outline_rounded),
                        onPressed: () => _save(
                          PackingState(
                            packed: {...packed}..remove(id),
                            custom: [...state.custom]..remove(label),
                          ),
                        ),
                      )
                    : null,
                onChanged: (checked) => _save(
                  PackingState(
                    packed: checked ?? false
                        ? {...packed, id}
                        : ({...packed}..remove(id)),
                    custom: state.custom,
                  ),
                ),
              ),
            const SizedBox(height: 12),
            TextField(
              key: const Key('packing-new'),
              controller: _newItem,
              maxLength: _maxItemLength,
              textInputAction: TextInputAction.done,
              // Typing on a soft keyboard sends no pointer events.
              onChanged: (_) => AppLockScope.read(context)?.registerActivity(),
              onSubmitted: (_) => _add(),
              decoration: InputDecoration(
                labelText: strings.packingAdd,
                suffixIcon: IconButton(
                  key: const Key('packing-add'),
                  tooltip: strings.packingAdd,
                  onPressed: _add,
                  icon: const Icon(Icons.add_rounded),
                ),
              ),
            ),
            if (packed.isNotEmpty)
              TextButton(
                key: const Key('packing-reset'),
                onPressed: () => _save(PackingState(custom: state.custom)),
                child: Text(strings.packingReset),
              ),
          ],
        );
      },
    );
  }
}
