import 'package:equatable/equatable.dart';

class TaskModel extends Equatable {
  final String title;
  final bool isCompleted;
  final String id;

  const TaskModel({
    required this.id,
    required this.title,
    required this.isCompleted,
  });

  @override
  List<Object?> get props => [id, title, isCompleted];

  TaskModel copyWith({String? id, String? title, bool? isCompleted}) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  Map<String, dynamic> toJson() {
    return {'title': title, 'isCompleted': isCompleted, 'id': id};
  }

  factory TaskModel.fromJson(Map<String, dynamic> map) {
    return TaskModel(
      title: map['title'] as String,
      isCompleted: map['isCompleted'] as bool,
      id: map['id'] as String,
    );
  }
}
