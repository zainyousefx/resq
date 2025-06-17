class UserModel {
  final String firstName;
  final String lastName;
  final String userName;
  final String email;
  final String password;
  final String phoneNumber;

  UserModel({
    required this.firstName,
    required this.lastName,
    required this.userName,
    required this.email,
    required this.password,
    required this.phoneNumber,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    firstName: json['first_name'],
    lastName: json['last_name'],
    userName: json['username'],
    email: json['email'],
    password: json['password'],
    phoneNumber: json['phone_number'],
  );

  Map<String, dynamic> toJson() => {
    'first_name': firstName,
    'last_name': lastName,
    'username': userName,
    'email': email,
    'password': password,
    'phone_number': phoneNumber,
  };
}
