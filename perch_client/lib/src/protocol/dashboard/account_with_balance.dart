/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:perch_client/src/protocol/protocol.dart' as _i80pax96;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../accounts/account.dart' as _ijs1hrmc;

/// An account with its server-computed balance. Not persisted.
abstract class AccountWithBalance
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AccountWithBalance._({
    required this.account,
    required this.balanceMinor,
    required this.balanceBaseMinor,
  });

  factory AccountWithBalance({
    required _ijs1hrmc.Account account,
    required int balanceMinor,
    required int balanceBaseMinor,
  }) = _AccountWithBalanceImpl;

  factory AccountWithBalance.fromJson(Map<String, dynamic> jsonSerialization) {
    return AccountWithBalance(
      account: _i80pax96.Protocol().deserialize<_ijs1hrmc.Account>(
        jsonSerialization['account'],
      ),
      balanceMinor: jsonSerialization['balanceMinor'] as int,
      balanceBaseMinor: jsonSerialization['balanceBaseMinor'] as int,
    );
  }

  _ijs1hrmc.Account account;

  /// Current balance in the account's own currency, minor units.
  int balanceMinor;

  /// [balanceMinor] converted into the user's base currency, minor units.
  int balanceBaseMinor;

  /// Returns a shallow copy of this [AccountWithBalance]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AccountWithBalance copyWith({
    _ijs1hrmc.Account? account,
    int? balanceMinor,
    int? balanceBaseMinor,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AccountWithBalance',
      'account': account.toJson(),
      'balanceMinor': balanceMinor,
      'balanceBaseMinor': balanceBaseMinor,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AccountWithBalance',
      'account': account.toJsonForProtocol(),
      'balanceMinor': balanceMinor,
      'balanceBaseMinor': balanceBaseMinor,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AccountWithBalanceImpl extends AccountWithBalance {
  _AccountWithBalanceImpl({
    required _ijs1hrmc.Account account,
    required int balanceMinor,
    required int balanceBaseMinor,
  }) : super._(
         account: account,
         balanceMinor: balanceMinor,
         balanceBaseMinor: balanceBaseMinor,
       );

  /// Returns a shallow copy of this [AccountWithBalance]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AccountWithBalance copyWith({
    _ijs1hrmc.Account? account,
    int? balanceMinor,
    int? balanceBaseMinor,
  }) {
    return AccountWithBalance(
      account: account ?? this.account.copyWith(),
      balanceMinor: balanceMinor ?? this.balanceMinor,
      balanceBaseMinor: balanceBaseMinor ?? this.balanceBaseMinor,
    );
  }
}
