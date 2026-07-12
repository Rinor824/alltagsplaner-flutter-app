import 'package:alltagsplaner/models/group.dart';
import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../states/task_state.dart';
import '../states/user_state.dart';
import 'package:provider/provider.dart';
import '../states/group_state.dart';

class TaskScreen extends StatelessWidget {
  final String? taskID;
  const TaskScreen({super.key, required this.taskID});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final taskState = context.watch<TaskState>();
    final currentUser = context.watch<UserState>();
    final loadTaskData = taskState.tasks.where((task) => task.id == taskID).toList();
    final task = loadTaskData.first;
    final description = task.description;
    final date = task.dueDate.toString();
    final points = task.points.toString();
    final title = task.title;
    final assignedUserId = task.assignedUserId.toString();
    final status = task.isCompleted.toString();
    final user = currentUser.users.where((currentUser) => currentUser.id == assignedUserId).toList();
    final user0 = user.first;
    final username = user0.name;

    return Scaffold(
      appBar: AppBar(title: Text(title, style: AppTextStyles.sectionTitle)),
      backgroundColor: AppColors.background,
      body:
      Container(
        padding: EdgeInsets.symmetric(vertical: 0, horizontal: 80),
        decoration: BoxDecoration(color:AppColors.border, borderRadius: BorderRadius.circular(50)),
        child:
      SingleChildScrollView(
        
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          
          children: [
      Row(
        children: [
          Text( '${l10n.description}:',
              style: AppTextStyles.cardTitle,),
          SizedBox(height: 10),

        ]
      ),
     Row(
        children: [
          Expanded(
            child:
              Text( description,
              style: AppTextStyles.body,
              softWrap: true),
          ),                              
        SizedBox(height: 70),

        ]
      ),
     
       Row(
          children: [
              Text('${l10n.deadline}:', style: AppTextStyles.cardTitle),
                            SizedBox(height: 10),

          ]
       ),
       Row(
        children: [
              Text(date, style: AppTextStyles.body),
                            SizedBox(height: 70),

          ]
        ),
        Row(
          children: [
              Text('${l10n.points}:', style: AppTextStyles.cardTitle),
                            SizedBox(height: 10),

          ]
        ),
        Row(
          children: [
              Text(points, style: AppTextStyles.body),
                            SizedBox(height: 70),

          ]
        ),
        Row(
          children: [
              Text("Status:", style: AppTextStyles.cardTitle),
                            SizedBox(height: 10),

          ],
        ),
        Row(
          children: [
              Text(status, style: AppTextStyles.body),
                            SizedBox(height: 70),

          ]
          ),
        
        Row(
          children: [
              Text('${l10n.responsibility}:',
              style: AppTextStyles.cardTitle,),
                            SizedBox(height: 10),

          ]
        ),
        Row(
          children: [
              Text(username, style: AppTextStyles.body),
                                          SizedBox(height: 70),

        ],
      ),
      Row(
        children: [
          
          IconButton(
            iconSize: 70,
            icon: Icon(Icons.edit_note),
            color: AppColors.primaryDark,
            onPressed: () {
                 Navigator.push(context, MaterialPageRoute(builder: (context) => Taskbearbeiten(taskID: taskID)),
                  );  
            },
            ),
            SizedBox(width: 200),

          IconButton(
            iconSize: 70,
            icon: Icon(Icons.check),
            color:AppColors.success,
            onPressed: () {
              Navigator.pop(context);
            },
            ),
        ],
      )
          ]
      )
      ),
      
      )
    );
  }
}

@override
class Taskbearbeiten extends StatelessWidget {
   final String? taskID;
   const Taskbearbeiten ({super.key, required this.taskID});

  @override
  Widget build(BuildContext context) { 
    final taskState = context.watch<TaskState>();
    final currentUser = context.watch<UserState>();
    final groupState = context.watch<GroupState>().members.where((Group) => Group.name == Group.name);
  
    final loadTaskData = taskState.tasks.where((task) => task.id == taskID).toList();
    final task = loadTaskData.first;
    final description = task.description;
    final date = task.dueDate.toString();
    final points = task.points.toString();
    final title = task.title;
    final assignedUserId = task.assignedUserId.toString();
    final status = task.isCompleted.toString();
    final user = currentUser.users.where((currentUser) => currentUser.id == assignedUserId).toList();
    final user0 = user.first;
    final username = user0.name;
  String name;
  String beschreibung;
  final datumUhrzeit;
  int punkte;

  return Scaffold(
      appBar: AppBar(title: Text(title, style: AppTextStyles.sectionTitle)),
      backgroundColor: AppColors.background,
      body:
       Container(
        padding: EdgeInsets.symmetric(vertical: 0, horizontal: 80),
        child: 
          Column(
            children: [
            Row(
                children: [
                Text("Aufgabe", style: AppTextStyles.cardTitle),
                SizedBox(width: 120),
                const SizedBox(
                  width: 550,
                  height: 40,
                  child: TextField(
                    obscureText: false,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Name'
                    ),
                  )
                  ),
                SizedBox(height: 80),
                ],
              ),
              Row(
                children: [
                Text("Beschreibung", style: AppTextStyles.cardTitle),
                SizedBox(width: 80),
                  const SizedBox(
                  width: 550,
                  height: 40,
                  child: TextField(
                    obscureText: false,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Beschreibung'
                    ),
                  ),
                  ),
                SizedBox(height: 80),
                ],
              ),
              Row(
                children: [
                  Text("Punkte", style: AppTextStyles.cardTitle),
                  SizedBox(width: 140),

                  TextButton.icon(
                    icon: Icon(Icons.circle),
                    label: const Text("2"),                                 
                    onPressed: () {
                      punkte = 2;
                    },
                  ),
                  TextButton.icon(
                    icon: Icon(Icons.circle),
                    label: const Text("4"),                                 
                    onPressed: () {
                      punkte = 4;
                    },
                  ),
                  TextButton.icon(
                    icon: Icon(Icons.circle),
                    label: const Text("8"),                                 
                    onPressed: () {
                      punkte = 8;
                    },
                  ), 
                SizedBox(height: 80),
                ],
              ),
              Row(
                children: [
                  Text("Zuständigkeiten", style: AppTextStyles.cardTitle,),
                  SizedBox(width: 80,),
                ],
              ),
              Row(
                children: [
                  Text(username, style: AppTextStyles.body,)
                ],
              ),
              Row(
                children: [
          IconButton(
            iconSize: 60,
            icon: Icon(Icons.check),
            color:AppColors.success,
            onPressed: () {
              Navigator.pop(context);
            },
            ),
            SizedBox(width: 150),
            TextButton.icon(
            icon: Icon(Icons.check),
            label: Text("Als erledigt makieren"),
            onPressed: () {
              Navigator.pop(context);
            },
            ),
                ]
              )
            ],
          ),
       )
  );
}
}
