class PasswordModel {
  final String id;
  final String title;
  final String username;
  final String password;
  final String website;
  final String notes;

  PasswordModel({
    required this.id,
    required this.title,
    required this.username,
    required this.password,
    required this.website,
    required this.notes,
  });

  factory PasswordModel.fromJson(Map<String, dynamic> json) {
    return PasswordModel(
      id: json["_id"],
      title: json["title"] ?? "",
      username: json["username"] ?? "",
      password: json["password"] ?? "",
      website: json["website"] ?? "",
      notes: json["notes"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "username": username,
      "password": password,
      "website": website,
      "notes": notes,
    };
  }
}