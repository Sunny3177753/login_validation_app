part of 'toggle_cubit.dart';

class ToggleState {
  bool isDark;
  bool toggleButton;
  ToggleState({required this.isDark, required this.toggleButton});
  ToggleState copyWith({bool? isDark, bool? toggleButton}) {
    return ToggleState(
      isDark: isDark ?? this.isDark,
      toggleButton: toggleButton ?? this.toggleButton,
    );
  }
}
