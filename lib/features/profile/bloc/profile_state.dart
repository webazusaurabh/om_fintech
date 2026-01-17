abstract class ProfileState {}

class ProfileInitialState extends ProfileState {}

class ProfileLoadingState extends ProfileState {}

class ProfileLoadedState extends ProfileState {
  final Map<String, dynamic> profileData;
  ProfileLoadedState(this.profileData);
}

class ProfileErrorState extends ProfileState {
  final String message;
  ProfileErrorState(this.message);
}

class ProfileUpdatedState extends ProfileState {
  final Map<String, dynamic> profileData;
  ProfileUpdatedState(this.profileData);
}
