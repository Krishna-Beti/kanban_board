void _reorderTask(
ReorderTaskEvent event,
Emitter<HomeState> emit,
) {

_tasks.removeWhere((t) => t.id == event.draggedTask.id);

event.draggedTask.status = event.targetTask.status;

final targetIndex = _tasks.indexWhere((t) => t.id == event.targetTask.id);

_tasks.insert(targetIndex, event.draggedTask);

emit(HomeLoaded(List.from(_tasks)));
}