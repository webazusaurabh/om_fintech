import 'package:bloc/bloc.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  Map<String, dynamic> profileData = {
    'name': 'John Doe',
    'email': 'john.doe@example.com',
    'phone': '+91 9876543210',
    'avatar': 'https://via.placeholder.com/150',
    'accountNumber': '1234567890',
    'bankName': 'ICICI Bank',
    'balance': '₹50,000',
  };

  ProfileBloc() : super(ProfileInitialState()) {
    on<ProfileInitialEvent>(_onProfileInitial);
    on<FetchProfileEvent>(_onFetchProfile);
    on<UpdateProfileEvent>(_onUpdateProfile);
  }

  Future<void> _onProfileInitial(
    ProfileInitialEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoadedState(profileData));
  }

  Future<void> _onFetchProfile(
    FetchProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoadingState());
    try {
      // TODO: Implement API call to fetch profile data
      await Future.delayed(const Duration(seconds: 1));
      emit(ProfileLoadedState(profileData));
    } catch (e) {
      emit(ProfileErrorState(e.toString()));
    }
  }

  Future<void> _onUpdateProfile(
    UpdateProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoadingState());
    try {
      // TODO: Implement API call to update profile
      await Future.delayed(const Duration(seconds: 1));
      profileData.addAll(event.profileData);
      emit(ProfileUpdatedState(profileData));
    } catch (e) {
      emit(ProfileErrorState(e.toString()));
    }
  }
}
