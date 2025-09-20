part of 'home_cubit.dart';

class HomeState {
  final List<ContactType> contacts;

  const HomeState({
    this.contacts = const [],
  });

  HomeState copyWith({
    List<ContactType>? contacts,
  }) {
    return HomeState(
      contacts: contacts ?? this.contacts,
    );
  }
}
