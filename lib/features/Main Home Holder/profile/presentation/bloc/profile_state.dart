part of 'profile_bloc.dart';

class ProfileState {
  String? name;
  String? phone;
  ProfileState({this.name, this.phone});

  ProfileState copyWith({String? name, String? phone}) {
    return ProfileState(name: name, phone: phone);
  }
}
