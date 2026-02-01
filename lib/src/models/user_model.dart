class UserModel {
  int? id;
  String username;
  String email;
  String? address;
  String? phone;
  String password;

  UserModel({
    this.id,
    required this.username,
    required this.email,
    this.address,
    this.phone,
    required this.password,
  });

  @override
  String toString() {
    return 'userModel{id: $id,username: $username,email: $email,address: $address,password: $password,phone: $phone}';
  }
}
