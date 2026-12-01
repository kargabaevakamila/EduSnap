class JournalEntry {
  const JournalEntry({
    required this.id,
    required this.title,
    required this.notes,
    required this.date,
    this.photos = const [],
  });
  final String id, title, notes;
  final DateTime date;
  // Base64 images keep the journal portable across mobile and web.
  final List<String> photos;
  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'notes': notes,
    'date': date.toIso8601String(),
    'photos': photos,
  };
  factory JournalEntry.fromJson(Map<String, dynamic> json) => JournalEntry(
    id: json['id'] as String,
    title: json['title'] as String,
    notes: json['notes'] as String,
    date: DateTime.parse(json['date'] as String),
    photos: List<String>.from(json['photos'] as List? ?? []),
  );
}
