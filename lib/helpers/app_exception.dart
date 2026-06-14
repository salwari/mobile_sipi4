class AppException implements Exception {
  final _message;
  final _prefix;

  AppException([this._message, this._prefix]);
  @override
  String toString() {
    // TODO: implement toString
    return "$_prefix$_message";
  }
}

class FecthDataException extends AppException {
  FecthDataException([String? message])
    : super(message, "Error During Communication: ");
}
class BadRequestException extends AppException {
  BadRequestException([message])
    : super(message, "Invalid Request: ");
}
class UnauthorisedtException extends AppException {
  UnauthorisedtException([message])
    : super(message, "Unauthorised: ");
}
class UnproccessableEntityException extends AppException {
  UnproccessableEntityException([message])
    : super(message, "Unprocessable Entity: ");
}
class InvalidInputException extends AppException {
  InvalidInputException([message])
    : super(message, "Invalid Input: ");
}