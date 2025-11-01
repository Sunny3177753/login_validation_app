import 'package:bloc/bloc.dart';

part 'toggle_state.dart';

class ToggleCubit extends Cubit<ToggleState> {
  ToggleCubit() : super(ToggleState(isDark: false, toggleButton: true));

  void toggleTheme() {
    emit(state.copyWith(isDark: !state.isDark));
  }

  void togglePasswordButtonPressed() {
    emit(state.copyWith(toggleButton: !state.toggleButton));
  }
}
