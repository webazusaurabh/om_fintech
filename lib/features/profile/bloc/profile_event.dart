abstract class ProfileEvent {}

class ProfileInitialEvent extends ProfileEvent {}

class FetchProfileEvent extends ProfileEvent {}

class UpdateProfileEvent extends ProfileEvent {
  final Map<String, dynamic> profileData;
  UpdateProfileEvent(this.profileData);
}
