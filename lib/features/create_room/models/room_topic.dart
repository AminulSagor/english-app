/// Popular topics offered on step 2.
enum RoomTopic {
  traveling('Traveling', 'travel'),
  movies('Movies', 'movie'),
  food('Food', 'food'),
  business('Business', 'business'),
  music('Music', 'music'),
  history('History', 'history');

  const RoomTopic(this.label, this.hashtag);

  final String label;

  /// Shown as "#movie" on the review step.
  final String hashtag;
}
