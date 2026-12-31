import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run".
        // You'll see the application has a purple toolbar.
        // Then, without quitting the app, try changing the seedColor
        // in the colorScheme below to Colors.green, and
        // then invoke "hot reload".
        //
        // Notice that the counter didn't reset back to zero;
        // the application state is not lost during the reload.
        // To reset the state, use hot restart instead.
        //
        // This works for code too, not just values.
        // Most code changes can be tested with a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application.
  // It is stateful, meaning that it has a State object
  // that contains fields that affect how it looks.

  // This class is the configuration for the state.
  // It holds the values provided by the parent widget.
  // Fields in a Widget subclass are always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var data = <Map<String, dynamic>>[];

  Future<void> on_read() async {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("ToDo")),
      body: ListView(
        children: [
          for (var d in data)
            Row(
              children: [
                Text("${d["title"]}", style: TextStyle(fontSize: 20)),
                Spacer(),
                IconButton(
                  onPressed: () => on_update(d["id"]),
                  icon: Icon(Icons.edit),
                ),
                IconButton(
                  onPressed: () => on_delete(d["id"]),
                  icon: Icon(Icons.delete),
                ),
              ],
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: on_create,
        child: Icon(Icons.add),
      ),
    );
  }

  Future<void> on_create() async {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    var todo = <String, dynamic>{
      "id": "$timestamp",
      "title": "new todo $timestamp",
    };

    data.add(todo);
    if (mounted) setState(() {});
  }

  Future<void> on_delete(String id) async {
    data.removeWhere((e) => e["id"] == id);
    if (mounted) setState(() {});
  }

  Future<void> on_update(String id) async {
    final item = data.firstWhere((e) => e["id"] == id);
    final controller = TextEditingController(text: item["title"] as String);

    final title = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Update todo"),
        content: TextField(controller: controller, autofocus: true),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text("Save"),
          ),
        ],
      ),
    );

    controller.dispose();

    if (title != null && title.trim().isNotEmpty && mounted) {
      item["title"] = title.trim();
      await on_read();
    }
  }
}
