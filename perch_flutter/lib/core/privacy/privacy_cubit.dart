import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/money.dart';

/// Whether money amounts are hidden across the app (the "I'm in public"
/// eye toggle on Home). State is `true` when amounts are hidden; the choice
/// persists across launches so a pocketed phone stays discreet.
class PrivacyCubit extends Cubit<bool> {
  PrivacyCubit(this._prefs) : super(_prefs.getBool(_key) ?? false);

  static const _key = 'hide_amounts';

  final SharedPreferences _prefs;

  Future<void> toggle() async {
    final hidden = !state;
    await _prefs.setBool(_key, hidden);
    emit(hidden);
  }
}

/// [Money.format], unless amounts are hidden — then the digits mask.
/// Watches [PrivacyCubit], so any widget formatting through this rebuilds
/// when the toggle flips. Use this (or [MoneyText]) for every displayed
/// amount; call [Money.format] directly only where privacy must not apply
/// (e.g. pre-filling an edit field).
String formatMoneyIn(
  BuildContext context,
  int minor,
  String currency, {
  bool showPlus = false,
}) {
  final hidden = context.watch<PrivacyCubit>().state;
  return hidden
      ? Money.masked(minor, currency, showPlus: showPlus)
      : Money.format(minor, currency, showPlus: showPlus);
}
