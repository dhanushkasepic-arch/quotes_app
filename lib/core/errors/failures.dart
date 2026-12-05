//Failure: A representation of an error
//         that the application can understand and handle.
//Exception: An error that occurs while executing
//            an operation, such as a Dio network exception.

abstract class Failure implements Exception {
  //implements Exception allows us to throw a Failure like an exception.
  final String message;
  //message stores a meaningful error message.

  const Failure(this.message);

  @override
  String toString() => message;
  //toString() ensures that when our BLoC calls e.toString(),
  // it gets our message rather than a generic exception description.
}

class NetworkFailure extends Failure {
  const NetworkFailure() : super('Please check your internet connection.');
}

class ServerFailure extends Failure {
  const ServerFailure() : super('Something went wrong on the server.');
}

class NotFoundFailure extends Failure {
  const NotFoundFailure() : super('The requested quote was not found.');
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure() : super('An unexpected error occurred.');
}

class AccountAlreadyExistsFailure extends Failure {
  const AccountAlreadyExistsFailure()
      : super('An account with this email already exists.');
}