class Users {
  String? id;
  String? username;
  String? email;
  String? password;
  Users({this.id, this.username, this.email, this.password});
  factory Users.fromMap(Map<String, dynamic> json) => Users(
    id: json['userid'],
    username: json['username'],
    email: json['email'],
    password: json['password'],
  );
  Map<String, dynamic> toMap() {
    return {
      'userid': id,
      'username': username,
      'email': email,
      'password': password,
    };
  }
}
