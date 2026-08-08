class UserModel {
  late String name;
  late String email;
  late String phone;
  late String password;

  UserModel({
    String? name,
    String? email,
    String? phone,
    String? password,
  }) {
    this.name = name!;
    this.email = email!;
    this.phone = phone!;
    this.password = password!;
  }
}
Map<String, UserModel?> users = {
  "user1": UserModel(
    name: "Raneem",
    email: "raneem@gmail.com",
    phone: "01012345678",
    password: "12345678",
  ),

   "user2": UserModel(
    name: "ahmed",
    email: "ahmed@gmail.com",
   phone: "01552345678",
    password: "12345678",
   ),
   "user3":UserModel(
    name: "shawky",
    email: "shawky@gmail.com",
    phone: "01552345678",
    password: "12345678",
   ),
};



