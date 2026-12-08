/// Level a room expects from its speakers.
enum SkillLevel {
  beginner('beginner', 'Beginner', 'Focus on basic greetings and simple vocabulary.'),
  intermediate(
    'intermediate',
    'Intermediate',
    'Fluid discussions with some complex sentence structures.',
  ),
  advanced('advanced', 'Advanced', 'Deep intellectual debates and native-level nuances.');

  const SkillLevel(this.apiValue, this.label, this.description);

  final String apiValue;
  final String label;
  final String description;
}
