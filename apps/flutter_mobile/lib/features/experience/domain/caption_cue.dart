class CaptionCue {
  const CaptionCue({
    required this.start,
    required this.end,
    required this.text,
  });

  final Duration start;
  final Duration end;
  final String text;

  bool contains(Duration position) => position >= start && position < end;
}

List<CaptionCue> parseWebVtt(String source) {
  final normalized = source.replaceAll('\r\n', '\n').trim();
  if (!normalized.startsWith('WEBVTT')) {
    throw const FormatException('Expected WEBVTT header.');
  }
  final cues = <CaptionCue>[];
  for (final block in normalized.split(RegExp(r'\n\s*\n')).skip(1)) {
    final lines = block.split('\n');
    final timingIndex = lines.indexWhere((line) => line.contains(' --> '));
    if (timingIndex < 0 || timingIndex == lines.length - 1) continue;
    final timing = lines[timingIndex].split(' --> ');
    if (timing.length != 2) throw const FormatException('Invalid cue timing.');
    cues.add(
      CaptionCue(
        start: _parseTimestamp(timing[0]),
        end: _parseTimestamp(timing[1]),
        text: lines.skip(timingIndex + 1).join(' ').trim(),
      ),
    );
  }
  if (cues.isEmpty) throw const FormatException('No caption cues found.');
  return List.unmodifiable(cues);
}

Duration _parseTimestamp(String value) {
  final parts = value.trim().split(':');
  if (parts.length != 2 && parts.length != 3) {
    throw const FormatException('Invalid WebVTT timestamp.');
  }
  final secondsParts = parts.last.split('.');
  if (secondsParts.length != 2) {
    throw const FormatException('Invalid WebVTT milliseconds.');
  }
  final hours = parts.length == 3 ? int.parse(parts[0]) : 0;
  final minutes = int.parse(parts[parts.length - 2]);
  final seconds = int.parse(secondsParts[0]);
  final milliseconds = int.parse(
    secondsParts[1].padRight(3, '0').substring(0, 3),
  );
  return Duration(
    hours: hours,
    minutes: minutes,
    seconds: seconds,
    milliseconds: milliseconds,
  );
}
