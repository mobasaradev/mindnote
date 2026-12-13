import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/features/notes/domain/note_category.dart';
import 'package:mindnote/features/notes/domain/note_detail.dart';
import 'package:mindnote/features/notes/domain/note_details_repository.dart';

/// One fixed sample note returned for every id, so the screens can be built
/// before notes are stored. Replace with a Drift-backed repository.
class SampleNoteDetailsRepository implements NoteDetailsRepository {
  const SampleNoteDetailsRepository();

  @override
  Future<Result<NoteDetail>> load(String id) async => Ok(
    NoteDetail(
      id: id,
      title: 'Meeting with Product Team',
      dateLabel: 'Oct 24, 2026',
      durationLabel: '45 min',
      isUrgent: true,
      recordingTitle: 'Meeting Recording',
      playbackLabel: '00:15:24 / 00:45:00',
      elapsedLabel: '15:24',
      remainingLabel: '-29:36',
      progress: 0.48,
      summary: const [
        'The team agreed on the Q4 roadmap, prioritizing the new '
            '"Smart Sync" feature for enterprise clients.',
        'Budget constraints require cutting marketing spend by 15% in '
            'November.',
        'User testing for the beta version showed a 20% increase in '
            'retention.',
      ],
      tasks: const [
        NoteTask(
          id: 't1',
          title: 'Sarah to finalize the mobile design mockups by Friday EOD.',
        ),
        NoteTask(
          id: 't2',
          title:
              'James to schedule follow-up with the Infrastructure team '
              'regarding API scalability.',
          isDone: true,
        ),
        NoteTask(
          id: 't3',
          title:
              'Update the shared roadmap document with the new timeline '
              'estimates.',
        ),
      ],
      speakers: const [
        Speaker(id: 'sp1', name: 'Sarah Miller'),
        Speaker(id: 'sp2', name: 'Speaker 2'),
      ],
      segments: const [
        TranscriptSegment(
          id: 's1',
          speakerId: 'sp1',
          timestamp: '00:05',
          text:
              "Good morning everyone. Let's dive right into the Q4 "
              'objectives. Our primary focus this quarter is the global '
              'expansion of the AI Notetaker service. We\'ve seen a 40% '
              'increase in demand from our enterprise partners in Europe, '
              'and we need to ensure our infrastructure is ready to handle '
              'that load.',
        ),
        TranscriptSegment(
          id: 's2',
          speakerId: 'sp2',
          timestamp: '01:25',
          text:
              "On the engineering side, we're prioritizing latency "
              'improvements for real-time transcription. We\'re currently at '
              'sub-500ms, but the goal for the end of the year is to hit '
              'that 200ms mark. This will make the "reader mode" feel '
              'instantaneous as people follow along during live meetings.',
        ),
        TranscriptSegment(
          id: 's3',
          speakerId: 'sp1',
          timestamp: '03:15',
          text:
              "That's great, David. How are we looking with the new UI "
              'components? The feedback from the beta testers mentioned they '
              'wanted more "book-like" controls for long-form transcripts. '
              'They find it exhausting to read thousands of words on a '
              'standard mobile layout.',
        ),
      ],
      transcriptTitle: 'Meeting Transcript: Q4 Strategy & Product Roadmap',
      category: NoteCategory.work,
      tags: const ['PRODUCT', 'Q4 PLANNING'],
      suggestedTags: const [
        'FEATURE',
        'ENTERPRISE',
        'WAVENOTE',
        'AI',
        'RELEASE',
      ],
    ),
  );
}
