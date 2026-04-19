class LoginResponse {
  final int statusCode;
  final LoginData ?data;
  final String message;
  final bool success;

  LoginResponse({
    required this.statusCode,
    required this.data,
    required this.message,
    required this.success,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      statusCode: json['statusCode'],
      data: json['data'] !=null 
      ? LoginData.fromJson(json['data']) 
      : null,
      message: json['message'],
      success: json['success'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'statusCode': statusCode,
      'data': data!.toJson(),
      'message': message,
      'success': success,
    };
  }
}

class LoginData {
  final User? user;
  final String? accessToken;
  final String? refreshToken;

  LoginData({
    this.user,
    this.accessToken,
    this.refreshToken,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      accessToken: json['accessToken'],
      refreshToken: json['refreshToken'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (user != null) 'user': user!.toJson(),
      'accessToken': accessToken,
      'refreshToken': refreshToken,
    };
  }
}

class User {
  final String? id;
  final Avatar? avatar;
  final String? username;
  final String? email;
  final String? role;
  final String? loginType;
  final bool? isEmailVerified;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;

  User({
    this.id,
    this.avatar,
    this.username,
    this.email,
    this.role,
    this.loginType,
    this.isEmailVerified,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'],
      avatar: json['avatar'] != null ? Avatar.fromJson(json['avatar']) : null,
      username: json['username'],
      email: json['email'],
      role: json['role'],
      loginType: json['loginType'],
      isEmailVerified: json['isEmailVerified'],
      createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt']) : null,
      v: json['__v'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      if (avatar != null) 'avatar': avatar!.toJson(),
      'username': username,
      'email': email,
      'role': role,
      'loginType': loginType,
      'isEmailVerified': isEmailVerified,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
      '__v': v,
    };
  }
}

class Avatar {
  final String? url;
  final String? localPath;
  final String? id;

  Avatar({
    this.url,
    this.localPath,
    this.id,
  });

  factory Avatar.fromJson(Map<String, dynamic> json) {
    return Avatar(
      url: json['url'],
      localPath: json['localPath'],
      id: json['_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'url': url,
      'localPath': localPath,
      '_id': id,
    };
  }
}