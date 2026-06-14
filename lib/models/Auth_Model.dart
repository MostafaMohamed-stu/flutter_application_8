class Auth_Model {
  final String message;
  final bool statusCode;

  Auth_Model({required this.message, required this.statusCode});

  factory Auth_Model.fromjson(Map<String, dynamic> json) {
    return Auth_Model(message: json['message'], statusCode: json['statusCode']);
  }
}
