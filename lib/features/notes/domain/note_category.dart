enum NoteCategory {
  work('Work', 'Professional tasks & meetings'),
  university('University', 'Lectures and study stuff'),
  ideas('Ideas', 'Creative thoughts & brainstorming'),
  personal('Personal', 'Private notes & daily life');

  const NoteCategory(this.label, this.description);

  final String label;
  final String description;
}
