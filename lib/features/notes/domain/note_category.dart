enum NoteCategory {
  work('Work'),
  university('University'),
  ideas('Ideas'),
  personal('Personal');

  const NoteCategory(this.label);

  final String label;
}
