import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../l10n/app_localizations.dart';
import 'network_media.dart';

/// Opens the phone's share sheet, or copies [text] when sharing is not
/// available and tells the user.
Future<void> shareText(BuildContext context, String text) async {
  final copied = AppLocalizations.of(context).shareCopied;
  final messenger = ScaffoldMessenger.of(context);
  if (await ExternalLinkLauncher.share(text)) return;
  await Clipboard.setData(ClipboardData(text: text));
  messenger.showSnackBar(SnackBar(content: Text(copied)));
}
