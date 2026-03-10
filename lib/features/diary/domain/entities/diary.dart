class Diary {
  final String diaryID;

  final String title;
  final DateTime date;
  final String content;

  Diary({
    required this.diaryID,
    required this.title,
    required this.date,
    required this.content,
  });

  // Diary copyWith({

  // })

  Map<String, dynamic> toJson() {
    return {
      'diaryID': diaryID,
      'title': title,
      'date': date,
      'content': content,
    };
  }

  factory Diary.fromJson(Map<String, dynamic> map) {
    return Diary(
      diaryID: map['diaryID'],
      title: map['title'],
      date: map['date'],
      content: map['content'],
    );
  }
}
