/// The pages of the welcome flow, in order.
enum WelcomeStep {
  capture(
    title: 'Capture Every Detail',
    subtitle: 'Record meetings and lectures, get accurate AI transcriptions.',
  ),
  insights(
    title: 'Instant Insights',
    subtitle:
        'AI-generated summaries and key takeaways automatically from every '
        'recorded session.',
  ),
  tasks(
    title: 'Actionable Tasks',
    subtitle: 'Turn meeting notes into prioritized action items in one place.',
  ),
  assistant(
    title: 'Meet Your AI Assistant',
    subtitle: 'Ask questions about your notes, tasks and meetings.',
    buttonLabel: 'Get Started',
  );

  const WelcomeStep({
    required this.title,
    required this.subtitle,
    this.buttonLabel = 'Continue',
  });

  final String title;
  final String subtitle;
  final String buttonLabel;

  bool get isLast => this == WelcomeStep.values.last;
}
