class SocialUserModel {
  String? email;
  String? name;
  String? password;
  String? uId;
  bool? isEmailVerified;
  SocialUserModel({
    required this.email,
    required this.name,
    required this.password,
    required this.uId,
    required this.isEmailVerified,
  });

  SocialUserModel.fromjson(Map<String, dynamic> json) {
    email = json['email'];
    name = json['name'];
    password = json['password'];
    uId = json['uId'];
    isEmailVerified = json['isEmailVerified'];
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'name': name,
      'password': password,
      'uId': uId,
      'isEmailVerified': isEmailVerified,
    };
  }
}
