part of 'task_bloc.dart';

@immutable
sealed class TaskState extends Equatable {
  final List<TaskModel> tasks;

  const TaskState(this.tasks);

  @override
  List<Object?> get props => [tasks];
}

final class TaskInitial extends TaskState {
  TaskInitial() : super([]);
}

final class TaskUpdated extends TaskState {
  const TaskUpdated(super.tasks);
}
