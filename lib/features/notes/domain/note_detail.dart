import 'package:mindnote/features/notes/domain/note_category.dart';

final class NoteTask {
  const NoteTask({required this.id, required this.title, this.isDone = false});

  final String id;
  final String title;
  final bool isDone;

  NoteTask copyWith({bool? isDone}) =>
      NoteTask(id: id, title: title, isDone: isDone ?? this.isDone);
}

final class Speaker {
  const Speaker({required this.id, required this.name});

  final String id;
  final String name;

  /// First letters of the first two words, e.g. "Sarah Miller" -> "SM".
  String get initials {
    final words = name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
    return words.take(2).map((w) => w[0].toUpperCase()).join();
  }

  Speaker copyWith({String? name}) => Speaker(id: id, name: name ?? this.name);
}

final class TranscriptSegment {
  const TranscriptSegment({
    required this.id,
    required this.speakerId,
    required this.timestamp,
    required this.text,
  });

  final String id;
  final String speakerId;

  /// Position in the recording, e.g. "00:05".
  final String timestamp;
  final String text;
}

/// Everything shown on the note details and transcript screens.
final class NoteDetail {
  const NoteDetail({
    required this.id,
    required this.title,
    required this.dateLabel,
    required this.durationLabel,
    required this.isUrgent,
    required this.recordingTitle,
    required this.playbackLabel,
    required this.elapsedLabel,
    required this.remainingLabel,
    required this.progress,
    required this.summary,
    required this.tasks,
    required this.speakers,
    required this.segments,
    required this.transcriptTitle,
    required this.category,
    required this.tags,
    required this.suggestedTags,
  });

  final String id;
  final String title;
  final String dateLabel;
  final String durationLabel;
  final bool isUrgent;
  final String recordingTitle;

  /// e.g. "00:15:24 / 00:45:00".
  final String playbackLabel;
  final String elapsedLabel;
  final String remainingLabel;

  /// Playback position, 0 to 1.
  final double progress;
  final List<String> summary;
  final List<NoteTask> tasks;
  final List<Speaker> speakers;
  final List<TranscriptSegment> segments;
  final String transcriptTitle;
  final NoteCategory category;
  final List<String> tags;
  final List<String> suggestedTags;

  Speaker speakerOf(TranscriptSegment segment) =>
      speakers.firstWhere((s) => s.id == segment.speakerId);

  NoteDetail copyWith({
    NoteCategory? category,
    List<String>? tags,
    List<NoteTask>? tasks,
    List<Speaker>? speakers,
  }) => NoteDetail(
    id: id,
    title: title,
    dateLabel: dateLabel,
    durationLabel: durationLabel,
    isUrgent: isUrgent,
    recordingTitle: recordingTitle,
    playbackLabel: playbackLabel,
    elapsedLabel: elapsedLabel,
    remainingLabel: remainingLabel,
    progress: progress,
    summary: summary,
    tasks: tasks ?? this.tasks,
    speakers: speakers ?? this.speakers,
    segments: segments,
    transcriptTitle: transcriptTitle,
    category: category ?? this.category,
    tags: tags ?? this.tags,
    suggestedTags: suggestedTags,
  );
}
