abstract class UserEvent {}

class NameChanged extends UserEvent {
  final String nama;

  NameChanged(this.nama);
}