import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mvvc_bloc/bloc/userevent.dart';
import 'package:mvvc_bloc/bloc/userstate.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  UserBloc() : super(UserState()) {
    on<NameChanged> ((event, emit) {
      emit(state.copyWith(nama: event.nama));
    });

    on<EmailChanged> ((event, emit) {
      emit(state.copyWith(email: event.email));
    });
  }
}