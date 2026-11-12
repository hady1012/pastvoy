import 'dart:io';

void main() {
  final file = File('lib/l10n/app_localizations_ar.dart');
  if (!file.existsSync()) {
    stderr.writeln('Run this tool from apps/flutter_mobile.');
    exitCode = 2;
    return;
  }

  final source = file.readAsStringSync();
  final normalized = source
      .replaceAll('\u2068', r'\u2068')
      .replaceAll('\u2069', r'\u2069');
  if (normalized != source) {
    file.writeAsStringSync(normalized);
  }
}
