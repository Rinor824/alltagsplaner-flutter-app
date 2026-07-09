import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../models/task.dart';
import '../states/task_state.dart';
import '../states/group_state.dart';


class CreateTaskScreen extends StatefulWidget {
  const CreateTaskScreen({super.key});

  @override
  State<CreateTaskScreen> createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends State<CreateTaskScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  DateTime _dueDate = DateTime.now();
  int _selectedPoints = 2;
  String? _assignedUserId;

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
    if (pickedDate == null) return;

    if (!mounted) return;
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_dueDate),
    );
    if (pickedTime == null) return;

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

  void _saveTask() {
    final l10n = AppLocalizations.of(context)!;
  if (_titleController.text.trim().isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.taskNameRequired)),
    );
    return;
  }

  final currentGroup = context.read<GroupState>().group;
  if (currentGroup == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.groupNotFound)),
    );
    return;
  }

  final newTask = Task(
    id: DateTime.now().millisecondsSinceEpoch.toString(),
    title: _titleController.text.trim(),
    description: _descriptionController.text.trim(),
    groupId: currentGroup.id,
    assignedUserId: _assignedUserId,
    dueDate: _dueDate,
    points: _selectedPoints,
  );

    context.read<TaskState>().addTask(newTask);

    final messenger = ScaffoldMessenger.of(context);
    Navigator.of(context).pop();
    messenger.showSnackBar(SnackBar(content: Text(l10n.taskCreatedConfirmation)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final groupMembers = context.watch<GroupState>().group?.memberIds ?? [];
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F8F8),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(l10n.newTask,
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: Colors.grey[300], height: 1.0),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                _buildRow('${l10n.name}:', TextField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    hintText: l10n.name,
                    hintStyle: TextStyle(color: Colors.grey),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey, width: 0.5),
                    ),
                  ),
                )),
                SizedBox(height: 24),
                _buildRow('${l10n.description}:', TextField(
                  controller: _descriptionController,
                  decoration: InputDecoration(
                    hintText: l10n.description,
                    hintStyle: TextStyle(color: Colors.grey),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey, width: 0.5),
                    ),
                  ),
                )),
                const SizedBox(height: 32),
                _buildRow('${l10n.deadline}:', GestureDetector(
                  onTap: _pickDate,
                  child: Row(
                    children: [
                      _buildGrayPill('${_dueDate.day}.${_dueDate.month}.${_dueDate.year}'),
                      const SizedBox(width: 8),
                      _buildGrayPill('${_dueDate.hour}:${_dueDate.minute.toString().padLeft(2, '0')}'),
                    ],
                  ),
                )),
                const SizedBox(height: 32),
                _buildRow('${l10n.points}:', Row(
                  children: [2, 4, 8].map((value) {
                    final isSelected = _selectedPoints == value;
                    final color = value == 2 ? Colors.green : value == 4 ? Colors.amber : Colors.red;
                    return Padding(
                      padding: const EdgeInsets.only(right: 16),
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedPoints = value),
                        child: _buildCirclePoint('$value', color, isSelected),
                      ),
                    );
                  }).toList(),
                )),
                const SizedBox(height: 32),
                _buildRow('${l10n.responsibility}:', DropdownButton<String?>(
                  value: _assignedUserId,
                  hint: const Text('Niemand', style: TextStyle(color: Colors.grey)),
                  isExpanded: true,
                  items: [
                    DropdownMenuItem<String?>(
                      value: null,
                      child: Text(l10n.nobody),
                    ),
                    ...groupMembers.map((memberId) => DropdownMenuItem<String?>(
                      value: memberId,
                      child: Text(memberId),
                    )),
                  ],
                  onChanged: (value) => setState(() => _assignedUserId = value),
                )),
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
                  onPressed: () => Navigator.of(context).pop(),
                  backgroundColor: Colors.red[400],
                  elevation: 0,
                  child: const Icon(Icons.close, color: Colors.black),
                ),
                const SizedBox(width: 16),
                FloatingActionButton(
                  heroTag: 'saveTask',
                  onPressed: _saveTask,
                  backgroundColor: Colors.green[400],
                  elevation: 0,
                  child: const Icon(Icons.check, color: Colors.black),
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
        SizedBox(width: 120, child: Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
        Expanded(child: child),
      ],
    );
  }

  Widget _buildGrayPill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(20)),
      child: Text(text, style: const TextStyle(fontSize: 14)),
    );
  }

  Widget _buildCirclePoint(String text, Color color, bool isSelected) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: isSelected ? Border.all(color: Colors.black, width: 3) : null,
      ),
      alignment: Alignment.center,
      child: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }
}