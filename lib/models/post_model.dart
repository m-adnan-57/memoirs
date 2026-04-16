class PostModel {
  final int? id;
  final String title;
  final String description;
  final String? image;
  final String date;
  final int userId;

  PostModel({
    this.id,
    required this.title,
    required this.description,
    this.image,
    required this.date,
    required this.userId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'image': image,
      'date': date,
      'userId': userId,
    };
  }

  factory PostModel.fromMap(Map<String, dynamic> map) {
    return PostModel(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      image: map['image'],
      date: map['date'],
      userId: map['userId'],
    );
  }

  PostModel copyWith({
    int? id,
    String? title,
    String? description,
    String? image,
    String? date,
    int? userId,
  }) {
    return PostModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      image: image ?? this.image,
      date: date ?? this.date,
      userId: userId ?? this.userId,
    );
  }
}
