class Quest {
  final String id;
  final String title;
  final bool done;

  const Quest({
    required this.id,
    required this.title,
    this.done = false,
  });

  Quest copyWith({
    String? id,
    String? title,
    bool? done,
  }) {
    return Quest(
      id: id ?? this.id,
      title: title ?? this.title,
      done: done ?? this.done,
    );
  }
}