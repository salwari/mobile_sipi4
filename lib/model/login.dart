class Login {
  int? code;
  bool? status;
  bool? error;
  String? token;
  int? userID;
  String? userEmail;
  int? role;

  Login({
    this.code,
    this.status,
    this.error,
    this.token,
    this.userEmail,
    this.userID,
    this.role,
  });

  factory Login.fromJson(Map<String, dynamic> obj) {
    var dataJson = obj['data'];
    var userJson = dataJson != null ? dataJson['user'] : null;

    int? role;
    if (userJson != null && userJson['role'] != null) {
      role = int.tryParse(userJson['role'].toString());
    } else if (dataJson != null && dataJson['role'] != null) {
      role = int.tryParse(dataJson['role'].toString());
    }
    
    return Login(
      code: obj['code'] as int?,
      status: obj['status'] as bool?,
      error: obj['error'] as bool?, 
      token: dataJson != null ? dataJson['token'] as String? : null,
      userID: userJson != null ? int.tryParse(userJson['id'].toString()) : null,
      userEmail: userJson != null ? userJson['email'] as String? : null,
      role: role,
    );
  }
}