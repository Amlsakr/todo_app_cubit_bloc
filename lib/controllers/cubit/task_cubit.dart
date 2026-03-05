import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:uuid/uuid.dart';

import '../../model/task_model.dart';

part 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit() : super(TaskInitial());

  void addTask(String title) {
    final TaskModel taskModel = TaskModel(
      id: Uuid().v4(),
      title: title,
      isCompleted: false,
    );
    //  emit(TaskUpdated([...state.tasks, taskModel]));
    emit(TaskUpdated(List.from(state.tasks)..add(taskModel)));
  }

  void removeTask(String id) {
    emit(
      TaskUpdated(List.from(state.tasks)..removeWhere((task) => task.id == id)),
    );
  }

  void toggleTask(String id) {
    final List<TaskModel> newList = state.tasks.map((task) {
      return task.id == id
          ? task.copyWith(isCompleted: !task.isCompleted)
          : task;
    }).toList();
    emit(TaskUpdated(newList));
  }
}
