abstract class UserEvent {}

class NameChanged extends UserEvent {
  final String nama;

  NameChanged(this.nama);
}

class EmailChanged extends UserEvent {
  final String email;

  EmailChanged(this.email);
}