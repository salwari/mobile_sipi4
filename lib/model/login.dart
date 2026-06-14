class Login {
  int? code;
  bool? status;
  bool? error;
  String? token;
  int? userID;
  String? userEmail;

  Login({
    this.code,
    this.status,
    this.error,
    this.token,
    this.userEmail,
    this.userID,
  });

  factory Login.fromJson(Map<String, dynamic> obj) {
    var dataJson = obj['data'];
    var userJson = dataJson != null ? dataJson['user'] : null;
    
    return Login(
      code: obj['code'] as int?,
      status: obj['status'] as bool?,
      error: obj['error'] as bool?, 
      token: dataJson != null ? dataJson['token'] as String? : null,
      
      userID: userJson != null ? int.tryParse(userJson['id'].toString()) : null,
      userEmail: userJson != null ? userJson['email'] as String? : null,
    );
  }
}