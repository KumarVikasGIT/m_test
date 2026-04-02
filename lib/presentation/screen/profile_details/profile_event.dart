abstract class ProfileEvent {}

class UserDataRequested extends ProfileEvent {
  final String userId;

  UserDataRequested(this.userId);
}

class UserDataUpdateRequested extends ProfileEvent {
  final String userId;
  final String firstName;
  final String lastName;

  UserDataUpdateRequested({
    required this.userId,
    required this.firstName,
    required this.lastName,
  });
}