import 'package:flutter/material.dart';
import 'package:kanban_board/core/constants/colors.dart';
import 'package:kanban_board/features/home/domain/entities/task_entity.dart';

class TaskCard extends StatelessWidget {

  final TaskEntity task;

  const TaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text(
              task.title,
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: kBlack,
                  fontSize: 16,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 6),

            Text(
              task.desc,
              style: const TextStyle(
                  color: Colors.grey),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}