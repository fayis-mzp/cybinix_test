import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc() : super(ProfileState()) {
    on<GetUserDataEvent>(getUserData);
  }

  getUserData(GetUserDataEvent event, Emitter<ProfileState> emit) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    final User? user = FirebaseAuth.instance.currentUser;
    preferences.setString("phone", user?.phoneNumber ?? "");
    emit(
      state.copyWith(
        name: preferences.getString("name") ?? event.name,
        phone: user?.phoneNumber ?? event.phone,
      ),
    );
  }
}
