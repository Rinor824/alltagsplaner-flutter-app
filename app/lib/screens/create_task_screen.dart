import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../models/task.dart';
import '../states/group_state.dart';
import '../states/task_state.dart';

class CreateTaskScreen extends StatefulWidget {
  final String? taskId;

  const CreateTaskScreen({
    super.key,
    this.taskId,
  });

  bool get isEditing => taskId != null;

  @override
  State<CreateTaskScreen> createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends State<CreateTaskScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  DateTime _dueDate = DateTime.now();
  int _selectedPoints = 2;
  String? _assignedUserId;

  Task? _editingTask;
  bool _taskDataLoaded = false;
  bool _isSaving = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!widget.isEditing || _taskDataLoaded) {
      return;
    }

    final task = context.read<TaskState>().taskById(widget.taskId!);

    /*
     * Sollte der TaskState seine Daten noch laden, wird hier noch nicht
     * _taskDataLoaded gesetzt. Dadurch kann didChangeDependencies später
     * erneut versuchen, die Aufgabe zu laden.
     */
    if (task == null) {
      return;
    }

    _editingTask = task;
    _titleController.text = task.title;
    _descriptionController.text = task.description;
    _dueDate = task.dueDate;
    _selectedPoints = task.points;
    _assignedUserId = task.assignedUserId;

    _taskDataLoaded = true;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _dueDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (pickedDate == null || !mounted) {
      return;
    }

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_dueDate),
    );

    if (pickedTime == null || !mounted) {
      return;
    }

    setState(() {
      _dueDate = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime.hour,
        pickedTime.minute,
      );
    });
  }

  Future<void> _saveTask() async {
    if (_isSaving) {
      return;
    }

    final l10n = AppLocalizations.of(context)!;

    final title = _titleController.text.trim();
    final description = _descriptionController.text.trim();

    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.taskNameRequired),
        ),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      final taskState = context.read<TaskState>();

      if (widget.isEditing) {
        final existingTask = _editingTask;

        if (existingTask == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Die Aufgabe wurde nicht gefunden.'),
            ),
          );
          return;
        }

        final updatedTask = existingTask.copyWith(
          title: title,
          description: description,
          dueDate: _dueDate,
          points: _selectedPoints,
          assignedUserId: _assignedUserId,
        );

        await taskState.updateTask(updatedTask);
      } else {
        final currentGroup = context.read<GroupState>().group;

        if (currentGroup == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.groupNotFound),
            ),
          );
          return;
        }

        final newTask = Task(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: title,
          description: description,
          groupId: currentGroup.id,
          assignedUserId: _assignedUserId,
          dueDate: _dueDate,
          points: _selectedPoints,
        );

        await taskState.addTask(newTask);
      }

      if (!mounted) {
        return;
      }

      final messenger = ScaffoldMessenger.of(context);

      Navigator.of(context).pop();

      messenger.showSnackBar(
        SnackBar(
          content: Text(
            widget.isEditing
                ? 'Aufgabe wurde aktualisiert.'
                : l10n.taskCreatedConfirmation,
          ),
        ),
      );
    } catch (error) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Aufgabe konnte nicht gespeichert werden: $error'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final groupMembers = context.watch<GroupState>().members;

    if (widget.isEditing && !_taskDataLoaded) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          title: const Text('Aufgabe bearbeiten'),
        ),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: AppColors.textPrimary,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          widget.isEditing ? 'Aufgabe bearbeiten' : l10n.newTask,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            color: AppColors.border,
            height: 1,
          ),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                _buildRow(
                  '${l10n.name}:',
                  TextField(
                    controller: _titleController,
                    decoration: InputDecoration(
                      hintText: l10n.name,
                      hintStyle: const TextStyle(
                        color: AppColors.textSecondary,
                      ),
                      enabledBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.textSecondary,
                          width: 0.5,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                _buildRow(
                  '${l10n.description}:',
                  TextField(
                    controller: _descriptionController,
                    minLines: 1,
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText: l10n.description,
                      hintStyle: const TextStyle(
                        color: AppColors.textSecondary,
                      ),
                      enabledBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.textSecondary,
                          width: 0.5,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                _buildRow(
                  '${l10n.deadline}:',
                  GestureDetector(
                    onTap: _pickDate,
                    child: Row(
                      children: [
                        _buildGrayPill(
                          '${_dueDate.day.toString().padLeft(2, '0')}.'
                          '${_dueDate.month.toString().padLeft(2, '0')}.'
                          '${_dueDate.year}',
                        ),
                        const SizedBox(width: 8),
                        _buildGrayPill(
                          '${_dueDate.hour.toString().padLeft(2, '0')}:'
                          '${_dueDate.minute.toString().padLeft(2, '0')}',
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                _buildRow(
                  '${l10n.points}:',
                  Row(
                    children: [2, 4, 8].map((value) {
                      final isSelected = _selectedPoints == value;

                      final color = switch (value) {
                        2 => AppColors.pointsEasy,
                        4 => AppColors.pointsMedium,
                        _ => AppColors.pointsHard,
                      };

                      return Padding(
                        padding: const EdgeInsets.only(right: 16),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedPoints = value;
                            });
                          },
                          child: _buildCirclePoint(
                            '$value',
                            color,
                            isSelected,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 32),
                _buildRow(
                  '${l10n.responsibility}:',
                  DropdownButton<String?>(
                    value: _assignedUserId,
                    hint: Text(
                      l10n.nobody,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    isExpanded: true,
                    items: [
                      DropdownMenuItem<String?>(
                        value: null,
                        child: Text(l10n.nobody),
                      ),
                      ...groupMembers.map(
                        (member) => DropdownMenuItem<String?>(
                          value: member.id,
                          child: Text(member.name),
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _assignedUserId = value;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),
          Positioned(
            bottom: 24,
            right: 24,
            child: Row(
              children: [
                FloatingActionButton(
                  heroTag: 'cancelTask',
                  onPressed: _isSaving
                      ? null
                      : () => Navigator.of(context).pop(),
                  backgroundColor: AppColors.danger,
                  elevation: 0,
                  child: const Icon(
                    Icons.close,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(width: 16),
                FloatingActionButton(
                  heroTag: 'saveTask',
                  onPressed: _isSaving ? null : _saveTask,
                  backgroundColor: AppColors.success,
                  elevation: 0,
                  child: _isSaving
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(
                          Icons.check,
                          color: AppColors.textPrimary,
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, Widget child) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(
          child: child,
        ),
      ],
    );
  }

  Widget _buildGrayPill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: AppColors.border,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _buildCirclePoint(
    String text,
    Color color,
    bool isSelected,
  ) {
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: isSelected
            ? Border.all(
                color: AppColors.textPrimary,
                width: 3,
              )
            : null,
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}