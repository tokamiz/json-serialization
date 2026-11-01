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
      "isActive": true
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
      "isActive": true
    }
  ]
  ''';

  Map<String, dynamic> userMap = jsonDecode(problematicJson);
  User userObject = User.fromJson(userMap);
  print("User: ${userObject.toString()}");
  print("");

  List<User> users = parseUserList(usersArrayString);

  if (users.length > 0) {
    for (User user in users) {
      if (user.name != 'Unbekannt') {
        print(user.toString());
      }
    }
  }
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
    try {
      return User(
        id: json['id'] as int,
        name: json['name'] as String,
        email: json['email'] as String?,
        age: json['age'] as int?,
        isActive: json['isActive'] as bool? ?? true,
      );
    } catch (e, stackTrace) {
      if (!json.containsKey('name') || json['name'] == null) {
        print("Name darf nicht fehlen oder leer sein!");
      } else if (!json.containsKey('id') || json['id'] == null) {
        print("Id darf nicht fehlen oder gleich '0' sein");
      } else if (!json.containsKey('isActive') || json['isActive'] == null) {
        print("isActive darf nicht fehlen oder gleich '0' sein");
      } else {
        print("Ein falscher Typ von einem Attribute!");
      }
      return User(id: 0, name: 'Unbekannt', isActive: false);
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
    return users;
  } catch (e, stackTrace) {
    print(e);
    return [];
  }
}
