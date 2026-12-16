import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/user_role.dart';

class RoleSelectionCubit extends Cubit<UserRole?> {
  RoleSelectionCubit() : super(null);

  void selectRole(UserRole role) => emit(role);

  void exitRole() => emit(null);
}
