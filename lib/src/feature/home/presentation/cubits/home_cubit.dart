import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/contract_enum.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState());

  void loadContacts() {
    emit(state.copyWith(
      contacts: [
        ContactType.family,
        ContactType.friend,
        ContactType.work,
      ],
    ));
  }
}
