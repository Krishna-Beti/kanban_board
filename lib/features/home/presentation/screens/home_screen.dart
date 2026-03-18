import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kanban_board/core/constants/colors.dart';
import 'package:kanban_board/features/add_task/presentation/screens/add_task_screen.dart';
import 'package:kanban_board/features/home/presentation/bloc/home_bloc.dart';
import 'package:kanban_board/features/home/domain/entities/task_entity.dart';
import 'components/task_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      getData();
    },);
  }

  void getData() {
    context.read<HomeBloc>().add(LoadTasksEvent());
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Kanban Board"), actions: [
        IconButton(onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => AddTaskScreen(),)).then((value) {
            getData();
          },);
        }, icon: Icon(Icons.add))
      ],),

      body: BlocBuilder<HomeBloc, HomeState>(

        builder: (context, state) {

          if (state is HomeLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is HomeError) {
            return Center(child: Text(state.message));
          }

          if (state is HomeLoaded) {

            final tasks = state.tasks;

            return Row(
              children: [
                _buildColumn("Todo", 0, tasks),
                _buildColumn("In Progress", 1, tasks),
                _buildColumn("Done", 2, tasks),
              ],
            );
          }

          return const SizedBox();
        },
      ),
    );
  }

  Widget _buildColumn(
      String title,
      int status,
      List<TaskEntity> tasks,
      ) {
    final columnTasks = tasks.where((t) => t.status == status).toList();

    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  color: kBlack,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Expanded(
              child: DragTarget<TaskEntity>(
                onAcceptWithDetails: (details) {
                  context.read<HomeBloc>().add(
                    MoveTaskEvent(
                      task: details.data,
                      newStatus: status,
                    ),
                  );
                },

                builder: (context, candidateData, rejectedData) {

                  /// Highlight column while dragging
                  bool isHovering = candidateData.isNotEmpty;

                  return Container(
                    color: isHovering
                        ? Colors.blue.withOpacity(0.1)
                        : Colors.transparent,

                    child: columnTasks.isEmpty
                        ? Center(
                      child: Text(
                        "No Data Found",
                        style: TextStyle(
                          color: kBlack,
                          fontSize: 12.sp,
                        ),
                      ),
                    )
                        : ListView.builder(
                      itemCount: columnTasks.length,
                      itemBuilder: (context, index) {
                        return _buildDraggableCard(
                          columnTasks[index],
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDraggableCard(TaskEntity task) {

    return DragTarget<TaskEntity>(

      onWillAcceptWithDetails: (details) =>
      details.data.id != task.id,

      onAcceptWithDetails: (details) {

        context.read<HomeBloc>().add(
          ReorderTaskEvent(
            draggedTask: details.data,
            targetTask: task,
          ),
        );
      },

      builder: (context, candidateData, rejectedData) {

        bool isHovering = candidateData.isNotEmpty;

        return Draggable<TaskEntity>(
          data: task,

          feedback: Material(
            elevation: 8,
            child: SizedBox(
              width: 250,
              child: TaskCard(task: task),
            ),
          ),

          childWhenDragging: Opacity(
            opacity: 0.3,
            child: TaskCard(task: task),
          ),

          child: Container(
            margin: EdgeInsets.only(
              top: isHovering ? 40 : 4,
              bottom: 4,
              left: 8,
              right: 8,
            ),
            child: TaskCard(task: task),
          ),
        );
      },
    );
  }
}