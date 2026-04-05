// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'intro_app_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$IntroAppState {
  int get currentIndex => throw _privateConstructorUsedError;
  bool get isCompleted => throw _privateConstructorUsedError;

  /// Create a copy of IntroAppState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $IntroAppStateCopyWith<IntroAppState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IntroAppStateCopyWith<$Res> {
  factory $IntroAppStateCopyWith(
          IntroAppState value, $Res Function(IntroAppState) then) =
      _$IntroAppStateCopyWithImpl<$Res, IntroAppState>;
  @useResult
  $Res call({int currentIndex, bool isCompleted});
}

/// @nodoc
class _$IntroAppStateCopyWithImpl<$Res, $Val extends IntroAppState>
    implements $IntroAppStateCopyWith<$Res> {
  _$IntroAppStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of IntroAppState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentIndex = null,
    Object? isCompleted = null,
  }) {
    return _then(_value.copyWith(
      currentIndex: null == currentIndex
          ? _value.currentIndex
          : currentIndex // ignore: cast_nullable_to_non_nullable
              as int,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$IntroAppStateImplCopyWith<$Res>
    implements $IntroAppStateCopyWith<$Res> {
  factory _$$IntroAppStateImplCopyWith(
          _$IntroAppStateImpl value, $Res Function(_$IntroAppStateImpl) then) =
      __$$IntroAppStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int currentIndex, bool isCompleted});
}

/// @nodoc
class __$$IntroAppStateImplCopyWithImpl<$Res>
    extends _$IntroAppStateCopyWithImpl<$Res, _$IntroAppStateImpl>
    implements _$$IntroAppStateImplCopyWith<$Res> {
  __$$IntroAppStateImplCopyWithImpl(
      _$IntroAppStateImpl _value, $Res Function(_$IntroAppStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of IntroAppState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentIndex = null,
    Object? isCompleted = null,
  }) {
    return _then(_$IntroAppStateImpl(
      currentIndex: null == currentIndex
          ? _value.currentIndex
          : currentIndex // ignore: cast_nullable_to_non_nullable
              as int,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$IntroAppStateImpl implements _IntroAppState {
  const _$IntroAppStateImpl({this.currentIndex = 0, this.isCompleted = false});

  @override
  @JsonKey()
  final int currentIndex;
  @override
  @JsonKey()
  final bool isCompleted;

  @override
  String toString() {
    return 'IntroAppState(currentIndex: $currentIndex, isCompleted: $isCompleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IntroAppStateImpl &&
            (identical(other.currentIndex, currentIndex) ||
                other.currentIndex == currentIndex) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted));
  }

  @override
  int get hashCode => Object.hash(runtimeType, currentIndex, isCompleted);

  /// Create a copy of IntroAppState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IntroAppStateImplCopyWith<_$IntroAppStateImpl> get copyWith =>
      __$$IntroAppStateImplCopyWithImpl<_$IntroAppStateImpl>(this, _$identity);
}

abstract class _IntroAppState implements IntroAppState {
  const factory _IntroAppState(
      {final int currentIndex, final bool isCompleted}) = _$IntroAppStateImpl;

  @override
  int get currentIndex;
  @override
  bool get isCompleted;

  /// Create a copy of IntroAppState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IntroAppStateImplCopyWith<_$IntroAppStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
