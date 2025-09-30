import 'package:flutter_bloc/flutter_bloc.dart';

/// EVENTOS
abstract class TaskEvent {}

class AddTaskEvent extends TaskEvent {
  final String task;
  AddTaskEvent(this.task);
}

class DeleteTaskEvent extends TaskEvent {
  final int index;
  DeleteTaskEvent(this.index);
}

/// ESTADO
class TaskState {
  final List<String> tasks;
  TaskState({required this.tasks});
}

/// BLOC
class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc() : super(TaskState(tasks: [])) {
    // Evento para agregar tarea
    on<AddTaskEvent>((event, emit) {
      final updatedTasks = List<String>.from(state.tasks)..add(event.task);
      emit(TaskState(tasks: updatedTasks));
    });

    // Evento para eliminar tarea
    on<DeleteTaskEvent>((event, emit) {
      final updatedTasks = List<String>.from(state.tasks)
        ..removeAt(event.index);
      emit(TaskState(tasks: updatedTasks));
    });
  }
}
