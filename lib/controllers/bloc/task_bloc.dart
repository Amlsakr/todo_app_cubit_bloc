import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:uuid/uuid.dart';

import '../../model/task_model.dart';

part 'task_event.dart';
part 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc() : super(TaskInitial()) {
    on<AddTaskEvent>(_addTask);
    on<RemoveTaskEvent>(_removeTask);
    on<ToggleTaskEvent>(_toggleTask);
  }

  FutureOr<void> _removeTask(RemoveTaskEvent event, Emitter<TaskState> emit) {
    emit(
      TaskUpdated(
        List.from(state.tasks)..removeWhere((task) => task.id == event.id),
      ),
    );
  }

  FutureOr<void> _toggleTask(ToggleTaskEvent event, Emitter<TaskState> emit) {
    final List<TaskModel> newList = state.tasks.map((task) {
      return task.id == event.id
          ? task.copyWith(isCompleted: !task.isCompleted)
          : task;
    }).toList();
    emit(TaskUpdated(newList));
  }

  FutureOr<void> _addTask(AddTaskEvent event, Emitter<TaskState> emit) {
    final TaskModel taskModel = TaskModel(
      id: Uuid().v4(),
      title: event.title,
      isCompleted: false,
    );
    emit(TaskUpdated(List.from(state.tasks)..add(taskModel)));
  }
}
