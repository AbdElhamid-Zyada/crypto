// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wallet_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$WalletState {
  WalletStatus get status => throw _privateConstructorUsedError;
  List<WalletAssetModel> get assets => throw _privateConstructorUsedError;
  bool get isBalanceVisible => throw _privateConstructorUsedError;
  int get selectedActionIndex => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Create a copy of WalletState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WalletStateCopyWith<WalletState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WalletStateCopyWith<$Res> {
  factory $WalletStateCopyWith(
          WalletState value, $Res Function(WalletState) then) =
      _$WalletStateCopyWithImpl<$Res, WalletState>;
  @useResult
  $Res call(
      {WalletStatus status,
      List<WalletAssetModel> assets,
      bool isBalanceVisible,
      int selectedActionIndex,
      String? errorMessage});
}

/// @nodoc
class _$WalletStateCopyWithImpl<$Res, $Val extends WalletState>
    implements $WalletStateCopyWith<$Res> {
  _$WalletStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WalletState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? assets = null,
    Object? isBalanceVisible = null,
    Object? selectedActionIndex = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as WalletStatus,
      assets: null == assets
          ? _value.assets
          : assets // ignore: cast_nullable_to_non_nullable
              as List<WalletAssetModel>,
      isBalanceVisible: null == isBalanceVisible
          ? _value.isBalanceVisible
          : isBalanceVisible // ignore: cast_nullable_to_non_nullable
              as bool,
      selectedActionIndex: null == selectedActionIndex
          ? _value.selectedActionIndex
          : selectedActionIndex // ignore: cast_nullable_to_non_nullable
              as int,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WalletStateImplCopyWith<$Res>
    implements $WalletStateCopyWith<$Res> {
  factory _$$WalletStateImplCopyWith(
          _$WalletStateImpl value, $Res Function(_$WalletStateImpl) then) =
      __$$WalletStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {WalletStatus status,
      List<WalletAssetModel> assets,
      bool isBalanceVisible,
      int selectedActionIndex,
      String? errorMessage});
}

/// @nodoc
class __$$WalletStateImplCopyWithImpl<$Res>
    extends _$WalletStateCopyWithImpl<$Res, _$WalletStateImpl>
    implements _$$WalletStateImplCopyWith<$Res> {
  __$$WalletStateImplCopyWithImpl(
      _$WalletStateImpl _value, $Res Function(_$WalletStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of WalletState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? assets = null,
    Object? isBalanceVisible = null,
    Object? selectedActionIndex = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_$WalletStateImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as WalletStatus,
      assets: null == assets
          ? _value._assets
          : assets // ignore: cast_nullable_to_non_nullable
              as List<WalletAssetModel>,
      isBalanceVisible: null == isBalanceVisible
          ? _value.isBalanceVisible
          : isBalanceVisible // ignore: cast_nullable_to_non_nullable
              as bool,
      selectedActionIndex: null == selectedActionIndex
          ? _value.selectedActionIndex
          : selectedActionIndex // ignore: cast_nullable_to_non_nullable
              as int,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$WalletStateImpl implements _WalletState {
  const _$WalletStateImpl(
      {this.status = WalletStatus.initial,
      final List<WalletAssetModel> assets = const [],
      this.isBalanceVisible = true,
      this.selectedActionIndex = 0,
      this.errorMessage})
      : _assets = assets;

  @override
  @JsonKey()
  final WalletStatus status;
  final List<WalletAssetModel> _assets;
  @override
  @JsonKey()
  List<WalletAssetModel> get assets {
    if (_assets is EqualUnmodifiableListView) return _assets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_assets);
  }

  @override
  @JsonKey()
  final bool isBalanceVisible;
  @override
  @JsonKey()
  final int selectedActionIndex;
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'WalletState(status: $status, assets: $assets, isBalanceVisible: $isBalanceVisible, selectedActionIndex: $selectedActionIndex, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WalletStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._assets, _assets) &&
            (identical(other.isBalanceVisible, isBalanceVisible) ||
                other.isBalanceVisible == isBalanceVisible) &&
            (identical(other.selectedActionIndex, selectedActionIndex) ||
                other.selectedActionIndex == selectedActionIndex) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      status,
      const DeepCollectionEquality().hash(_assets),
      isBalanceVisible,
      selectedActionIndex,
      errorMessage);

  /// Create a copy of WalletState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WalletStateImplCopyWith<_$WalletStateImpl> get copyWith =>
      __$$WalletStateImplCopyWithImpl<_$WalletStateImpl>(this, _$identity);
}

abstract class _WalletState implements WalletState {
  const factory _WalletState(
      {final WalletStatus status,
      final List<WalletAssetModel> assets,
      final bool isBalanceVisible,
      final int selectedActionIndex,
      final String? errorMessage}) = _$WalletStateImpl;

  @override
  WalletStatus get status;
  @override
  List<WalletAssetModel> get assets;
  @override
  bool get isBalanceVisible;
  @override
  int get selectedActionIndex;
  @override
  String? get errorMessage;

  /// Create a copy of WalletState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WalletStateImplCopyWith<_$WalletStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
