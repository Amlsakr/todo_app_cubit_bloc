// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:todo_app_cubit/controllers/cubit/task_cubit.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
//       home: MyHomePage(title: 'Flutter Demo Home Page'),
//     );
//   }
// }
//
// class MyHomePage extends StatelessWidget {
//   MyHomePage({super.key, required this.title});
//
//   final String title;
//   final TextEditingController _controller = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//         title: Text(title),
//       ),
//       body: BlocProvider(
//         create: (BuildContext context) => TaskCubit(),
//         child: BlocBuilder<TaskCubit, TaskState>(
//           builder: (context, state) {
//             final controller = context.read<TaskCubit>();
//             return Column(
//               children: [
//                 TextField(
//                   controller: _controller,
//                   decoration: InputDecoration(hintText: "Enter a Task"),
//                 ),
//                 ElevatedButton(
//                   onPressed: () {
//                     if (_controller.text.isEmpty) return;
//                     controller.addTask(_controller.text);
//                     _controller.clear();
//                   },
//                   child: Text("Add Task"),
//                 ),
//                 Expanded(
//                   child: ListView.builder(
//                     itemCount: state.tasks.length,
//                     itemBuilder: (BuildContext context, int index) {
//                       final task = state.tasks[index];
//                       return ListTile(
//                         title: Text(task.title),
//                         leading: Checkbox(
//                           value: task.isCompleted,
//                           onChanged: (value) {
//                             controller.toggleTask(task.id);
//                           },
//                         ),
//                         trailing: IconButton(
//                           onPressed: () {
//                             controller.removeTask(task.id);
//                           },
//                           icon: Icon(Icons.delete),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
