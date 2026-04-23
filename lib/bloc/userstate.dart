import 'package:mvvc_bloc/model/user.dart';

class UserState {
  final String nama;
  final String email;

  UserState({
    required this.nama,
    required this.email
});

  UserState copyWith({String? nama, String? email}) {
    return UserState(
        nama:  nama ?? this.nama,
        email: email ?? this.email
    );
  }

}