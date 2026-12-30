import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../discover/domain/destination.dart';
import '../../discover/presentation/destination_details_screen.dart';

/// The common layout of the travel tools: a title and a scrolling column.
class ToolPage extends StatelessWidget {
  const ToolPage({
    required this.title,
    required this.children,
    this.actions,
    super.key,
  });

  final String title;
  final List<Widget> children;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title), actions: actions),
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: children,
          ),
        ),
      ),
    ),
  );
}

void openDestination(BuildContext context, Destination destination) =>
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DestinationDetailsScreen(destination: destination),
      ),
    );

String formatDistance(BuildContext context, double kilometres) =>
    MaterialLocalizations.of(context).formatDecimal(kilometres.round());

/// Tells the user when [saving] did not work.
Future<void> reportFailedSave(BuildContext context, Future<bool> saving) async {
  final message = AppLocalizations.of(context).visitedSaveFailed;
  final messenger = ScaffoldMessenger.of(context);
  if (!await saving) {
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }
}
