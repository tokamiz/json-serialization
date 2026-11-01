import 'dart:convert';

void main() {
  String problematicJson = '''
  {
    "id": 1,
    "name": "Max Mustermann", 
    "email": null,
    "isActive": true
  }
  ''';

  String usersArrayString = '''[
    {
      "id": 1,
      "name": "Judith Smith",
      "email": "jsmith@google.com",
      "age": 22,
      "isActive": false
    },
    {
      "id": 2,
      "name": "Wolfgang Müller",
      "email": "wmueller.com",
      "isActive": true
    },
    {
      "id": 3,
      "name": "Sofia Pfeiffer",
      "isActive": false
    }
  ]
  ''';

  Map<String, dynamic> userMap = jsonDecode(problematicJson);
  User userObject = User.fromJson(userMap);
  print("User: ${userObject.toString()}");
  print("");
  List<User> errorUser = parseUserList(problematicJson);
  print(errorUser.toString());

  print("----------------------------------------------");

  List<User> users = parseUserList(usersArrayString);

  if (users.length > 0) {
    for (User user in users) {
        print(user.toString());
        print("");
    }
  }
  print("----------------------------------------------");
}

class User {
  int id;
  String name;
  String? email;
  int? age;
  bool isActive;

  User({
    required this.id,
    required this.name,
    this.email,
    this.age,
    required this.isActive,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'age': age,
      'isActive': isActive,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    print("print: $json");
    print("");
    try {
      return User(
        id: json['id'] as int,
        name: json['name'] as String,
        email: json['email'] as String? ?? "muster@gmail.com",
        age: json['age'] as int? ?? 18,
        isActive: json['isActive'] as bool? ?? true,
      );
    } catch (e) {
      if (!json.containsKey('name') || json['name'] == null) {
        print("Name darf nicht fehlen oder leer sein!");
      } else if (!json.containsKey('id') || json['id'] == null) {
        print("Id darf nicht fehlen oder gleich '0' sein");
      } else if (!json.containsKey('isActive') || json['isActive'] == null) {
        print("isActive darf nicht fehlen oder gleich '0' sein");
      } else {
        print("Ein falscher Typ von einem Attribute!");
      }
      return parseUserList(json.toString()).first;
    }
  
  }

  @override
  String toString() {
    return 'Id: $id Name: "$name",${email != null ? " Email: '$email'," : ""} ${age != null ? " Alter: '$age'," : ""} Active: $isActive';
  }
}

List<User> parseUserList(String jsonString) {
  try {
    final dynamic decodedJson = jsonDecode(jsonString);

    if (decodedJson is! List) {
      print("Json enthält keine Liste");
      return [];
    }

    List<User> users = List<User>.from(
      decodedJson.map((user) => User.fromJson(user as Map<String, dynamic>)),
    );

    print("users: $users");
    return users;
  } catch (e) {
    print(e);
    return [];
  }
}
