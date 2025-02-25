import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'edit_student_controller.dart';

class EditStudentScreen extends ConsumerStatefulWidget {
  const EditStudentScreen({this.studentId, super.key});
  final int? studentId;

  @override
  ConsumerState<EditStudentScreen> createState() => _EditStudentScreenState();
}

class _EditStudentScreenState extends ConsumerState<EditStudentScreen> {
  final _formKey = GlobalKey<FormState>();
  static const Key _nameKey = Key('name');
  final _nameController = TextEditingController();
  late final EditStudentController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        ref.read(editStudentControllerProvider(widget.studentId).notifier);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(editStudentControllerProvider(widget.studentId));
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Student - ${widget.studentId}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child:state.when(
        error: (error, st) => Text('Error: $error'),
        loading: () => const CircularProgressIndicator(),
        data: (student) {
          _nameController.text = student.name;
          return Form(
            key: _formKey,
            child: Semantics(
              label: 'name',
              child: Column(
            children: [
              TextFormField(
                key: _nameKey,
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                ),
                autocorrect: false,
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children:[
                  Visibility(
                        visible: student.id != null,
                        child: ElevatedButton(
                          onPressed: () {
                            _controller.delete();
                          },
                          child: const Text('Delete'),
                        ),
                      ),
                  ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            _controller.save(name: _nameController.text);
                          }
                        },
                        child: const Text('Save'),
                      ),
                ],
              ),
            ],
            ),
          ),
      );
    },
      ),
    ),
    );
  }
}
