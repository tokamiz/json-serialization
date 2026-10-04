import 'dart:convert';

// ## Grundlegende JSON-Operationen implementieren
void main() {
  print("######### getTasks #########");
  Map<String, dynamic> tasks = {
    'taskTitle': 'Einkaufen gehen',
    'priority': 3,
    'isCompleted': false,
    'dueDate': null,
    'tags': ["Haushalt", "Wichtig"],
  };

  String jsonTasks = jsonEncode(tasks);
  print("jsonTasks: $jsonTasks");

  String serverResponse =
      '{"taskTitle":"Projekt abschließen","priority":1,"isCompleted":true,"dueDate":"2024-12-31","tags":["Arbeit","Deadline"]}';

  Map<String, dynamic> serverTasks = jsonDecode(serverResponse);
  serverTasks.forEach((task, index) {
    print("$task: $index");
  });
}
