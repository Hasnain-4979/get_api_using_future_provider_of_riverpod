import 'dart:convert';

class PostsModelClass {
  final int userId;
  final int id;
  final String title;
  final String body;

  PostsModelClass({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  PostsModelClass copyWith({
    int? userId,
    int? id,
    String? title,
    String? body,
  }) {
    return PostsModelClass(
      userId: userId ?? this.userId,
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'userId': userId,
      'id': id,
      'title': title,
      'body': body,
    };
  }

  factory PostsModelClass.fromMap(Map<String, dynamic> map) {
    return PostsModelClass(
      userId: map['userId'] as int,
      id: map['id'] as int,
      title: map['title'] as String,
      body: map['body'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory PostsModelClass.fromJson(String source) =>
      PostsModelClass.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'PostsModelClass(userId: $userId, id: $id, title: $title, body: $body)';
  }

  @override
  bool operator ==(covariant PostsModelClass other) {
    if (identical(this, other)) return true;

    return other.userId == userId &&
        other.id == id &&
        other.title == title &&
        other.body == body;
  }

  @override
  int get hashCode {
    return userId.hashCode ^ id.hashCode ^ title.hashCode ^ body.hashCode;
  }
}
