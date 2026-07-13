// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$AuthScreenState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(String? message) loading,
    required TResult Function(String verificationId, String phoneNumber)
    otpSent,
    required TResult Function(UserEntity user) authenticated,
    required TResult Function() unauthenticated,
    required TResult Function(String message) error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(String? message)? loading,
    TResult? Function(String verificationId, String phoneNumber)? otpSent,
    TResult? Function(UserEntity user)? authenticated,
    TResult? Function()? unauthenticated,
    TResult? Function(String message)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(String? message)? loading,
    TResult Function(String verificationId, String phoneNumber)? otpSent,
    TResult Function(UserEntity user)? authenticated,
    TResult Function()? unauthenticated,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ScreenInitial value) initial,
    required TResult Function(_ScreenLoading value) loading,
    required TResult Function(_ScreenOtpSent value) otpSent,
    required TResult Function(_ScreenAuthenticated value) authenticated,
    required TResult Function(_ScreenUnauthenticated value) unauthenticated,
    required TResult Function(_ScreenError value) error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ScreenInitial value)? initial,
    TResult? Function(_ScreenLoading value)? loading,
    TResult? Function(_ScreenOtpSent value)? otpSent,
    TResult? Function(_ScreenAuthenticated value)? authenticated,
    TResult? Function(_ScreenUnauthenticated value)? unauthenticated,
    TResult? Function(_ScreenError value)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ScreenInitial value)? initial,
    TResult Function(_ScreenLoading value)? loading,
    TResult Function(_ScreenOtpSent value)? otpSent,
    TResult Function(_ScreenAuthenticated value)? authenticated,
    TResult Function(_ScreenUnauthenticated value)? unauthenticated,
    TResult Function(_ScreenError value)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthScreenStateCopyWith<$Res> {
  factory $AuthScreenStateCopyWith(
    AuthScreenState value,
    $Res Function(AuthScreenState) then,
  ) = _$AuthScreenStateCopyWithImpl<$Res, AuthScreenState>;
}

/// @nodoc
class _$AuthScreenStateCopyWithImpl<$Res, $Val extends AuthScreenState>
    implements $AuthScreenStateCopyWith<$Res> {
  _$AuthScreenStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthScreenState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$ScreenInitialImplCopyWith<$Res> {
  factory _$$ScreenInitialImplCopyWith(
    _$ScreenInitialImpl value,
    $Res Function(_$ScreenInitialImpl) then,
  ) = __$$ScreenInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ScreenInitialImplCopyWithImpl<$Res>
    extends _$AuthScreenStateCopyWithImpl<$Res, _$ScreenInitialImpl>
    implements _$$ScreenInitialImplCopyWith<$Res> {
  __$$ScreenInitialImplCopyWithImpl(
    _$ScreenInitialImpl _value,
    $Res Function(_$ScreenInitialImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthScreenState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ScreenInitialImpl implements _ScreenInitial {
  const _$ScreenInitialImpl();

  @override
  String toString() {
    return 'AuthScreenState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ScreenInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(String? message) loading,
    required TResult Function(String verificationId, String phoneNumber)
    otpSent,
    required TResult Function(UserEntity user) authenticated,
    required TResult Function() unauthenticated,
    required TResult Function(String message) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(String? message)? loading,
    TResult? Function(String verificationId, String phoneNumber)? otpSent,
    TResult? Function(UserEntity user)? authenticated,
    TResult? Function()? unauthenticated,
    TResult? Function(String message)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(String? message)? loading,
    TResult Function(String verificationId, String phoneNumber)? otpSent,
    TResult Function(UserEntity user)? authenticated,
    TResult Function()? unauthenticated,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ScreenInitial value) initial,
    required TResult Function(_ScreenLoading value) loading,
    required TResult Function(_ScreenOtpSent value) otpSent,
    required TResult Function(_ScreenAuthenticated value) authenticated,
    required TResult Function(_ScreenUnauthenticated value) unauthenticated,
    required TResult Function(_ScreenError value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ScreenInitial value)? initial,
    TResult? Function(_ScreenLoading value)? loading,
    TResult? Function(_ScreenOtpSent value)? otpSent,
    TResult? Function(_ScreenAuthenticated value)? authenticated,
    TResult? Function(_ScreenUnauthenticated value)? unauthenticated,
    TResult? Function(_ScreenError value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ScreenInitial value)? initial,
    TResult Function(_ScreenLoading value)? loading,
    TResult Function(_ScreenOtpSent value)? otpSent,
    TResult Function(_ScreenAuthenticated value)? authenticated,
    TResult Function(_ScreenUnauthenticated value)? unauthenticated,
    TResult Function(_ScreenError value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _ScreenInitial implements AuthScreenState {
  const factory _ScreenInitial() = _$ScreenInitialImpl;
}

/// @nodoc
abstract class _$$ScreenLoadingImplCopyWith<$Res> {
  factory _$$ScreenLoadingImplCopyWith(
    _$ScreenLoadingImpl value,
    $Res Function(_$ScreenLoadingImpl) then,
  ) = __$$ScreenLoadingImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$ScreenLoadingImplCopyWithImpl<$Res>
    extends _$AuthScreenStateCopyWithImpl<$Res, _$ScreenLoadingImpl>
    implements _$$ScreenLoadingImplCopyWith<$Res> {
  __$$ScreenLoadingImplCopyWithImpl(
    _$ScreenLoadingImpl _value,
    $Res Function(_$ScreenLoadingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthScreenState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = freezed}) {
    return _then(
      _$ScreenLoadingImpl(
        message: freezed == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$ScreenLoadingImpl implements _ScreenLoading {
  const _$ScreenLoadingImpl({this.message});

  @override
  final String? message;

  @override
  String toString() {
    return 'AuthScreenState.loading(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScreenLoadingImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of AuthScreenState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ScreenLoadingImplCopyWith<_$ScreenLoadingImpl> get copyWith =>
      __$$ScreenLoadingImplCopyWithImpl<_$ScreenLoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(String? message) loading,
    required TResult Function(String verificationId, String phoneNumber)
    otpSent,
    required TResult Function(UserEntity user) authenticated,
    required TResult Function() unauthenticated,
    required TResult Function(String message) error,
  }) {
    return loading(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(String? message)? loading,
    TResult? Function(String verificationId, String phoneNumber)? otpSent,
    TResult? Function(UserEntity user)? authenticated,
    TResult? Function()? unauthenticated,
    TResult? Function(String message)? error,
  }) {
    return loading?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(String? message)? loading,
    TResult Function(String verificationId, String phoneNumber)? otpSent,
    TResult Function(UserEntity user)? authenticated,
    TResult Function()? unauthenticated,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ScreenInitial value) initial,
    required TResult Function(_ScreenLoading value) loading,
    required TResult Function(_ScreenOtpSent value) otpSent,
    required TResult Function(_ScreenAuthenticated value) authenticated,
    required TResult Function(_ScreenUnauthenticated value) unauthenticated,
    required TResult Function(_ScreenError value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ScreenInitial value)? initial,
    TResult? Function(_ScreenLoading value)? loading,
    TResult? Function(_ScreenOtpSent value)? otpSent,
    TResult? Function(_ScreenAuthenticated value)? authenticated,
    TResult? Function(_ScreenUnauthenticated value)? unauthenticated,
    TResult? Function(_ScreenError value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ScreenInitial value)? initial,
    TResult Function(_ScreenLoading value)? loading,
    TResult Function(_ScreenOtpSent value)? otpSent,
    TResult Function(_ScreenAuthenticated value)? authenticated,
    TResult Function(_ScreenUnauthenticated value)? unauthenticated,
    TResult Function(_ScreenError value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _ScreenLoading implements AuthScreenState {
  const factory _ScreenLoading({final String? message}) = _$ScreenLoadingImpl;

  String? get message;

  /// Create a copy of AuthScreenState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ScreenLoadingImplCopyWith<_$ScreenLoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ScreenOtpSentImplCopyWith<$Res> {
  factory _$$ScreenOtpSentImplCopyWith(
    _$ScreenOtpSentImpl value,
    $Res Function(_$ScreenOtpSentImpl) then,
  ) = __$$ScreenOtpSentImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String verificationId, String phoneNumber});
}

/// @nodoc
class __$$ScreenOtpSentImplCopyWithImpl<$Res>
    extends _$AuthScreenStateCopyWithImpl<$Res, _$ScreenOtpSentImpl>
    implements _$$ScreenOtpSentImplCopyWith<$Res> {
  __$$ScreenOtpSentImplCopyWithImpl(
    _$ScreenOtpSentImpl _value,
    $Res Function(_$ScreenOtpSentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthScreenState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? verificationId = null, Object? phoneNumber = null}) {
    return _then(
      _$ScreenOtpSentImpl(
        verificationId: null == verificationId
            ? _value.verificationId
            : verificationId // ignore: cast_nullable_to_non_nullable
                  as String,
        phoneNumber: null == phoneNumber
            ? _value.phoneNumber
            : phoneNumber // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$ScreenOtpSentImpl implements _ScreenOtpSent {
  const _$ScreenOtpSentImpl({
    required this.verificationId,
    required this.phoneNumber,
  });

  @override
  final String verificationId;
  @override
  final String phoneNumber;

  @override
  String toString() {
    return 'AuthScreenState.otpSent(verificationId: $verificationId, phoneNumber: $phoneNumber)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScreenOtpSentImpl &&
            (identical(other.verificationId, verificationId) ||
                other.verificationId == verificationId) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber));
  }

  @override
  int get hashCode => Object.hash(runtimeType, verificationId, phoneNumber);

  /// Create a copy of AuthScreenState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ScreenOtpSentImplCopyWith<_$ScreenOtpSentImpl> get copyWith =>
      __$$ScreenOtpSentImplCopyWithImpl<_$ScreenOtpSentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(String? message) loading,
    required TResult Function(String verificationId, String phoneNumber)
    otpSent,
    required TResult Function(UserEntity user) authenticated,
    required TResult Function() unauthenticated,
    required TResult Function(String message) error,
  }) {
    return otpSent(verificationId, phoneNumber);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(String? message)? loading,
    TResult? Function(String verificationId, String phoneNumber)? otpSent,
    TResult? Function(UserEntity user)? authenticated,
    TResult? Function()? unauthenticated,
    TResult? Function(String message)? error,
  }) {
    return otpSent?.call(verificationId, phoneNumber);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(String? message)? loading,
    TResult Function(String verificationId, String phoneNumber)? otpSent,
    TResult Function(UserEntity user)? authenticated,
    TResult Function()? unauthenticated,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (otpSent != null) {
      return otpSent(verificationId, phoneNumber);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ScreenInitial value) initial,
    required TResult Function(_ScreenLoading value) loading,
    required TResult Function(_ScreenOtpSent value) otpSent,
    required TResult Function(_ScreenAuthenticated value) authenticated,
    required TResult Function(_ScreenUnauthenticated value) unauthenticated,
    required TResult Function(_ScreenError value) error,
  }) {
    return otpSent(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ScreenInitial value)? initial,
    TResult? Function(_ScreenLoading value)? loading,
    TResult? Function(_ScreenOtpSent value)? otpSent,
    TResult? Function(_ScreenAuthenticated value)? authenticated,
    TResult? Function(_ScreenUnauthenticated value)? unauthenticated,
    TResult? Function(_ScreenError value)? error,
  }) {
    return otpSent?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ScreenInitial value)? initial,
    TResult Function(_ScreenLoading value)? loading,
    TResult Function(_ScreenOtpSent value)? otpSent,
    TResult Function(_ScreenAuthenticated value)? authenticated,
    TResult Function(_ScreenUnauthenticated value)? unauthenticated,
    TResult Function(_ScreenError value)? error,
    required TResult orElse(),
  }) {
    if (otpSent != null) {
      return otpSent(this);
    }
    return orElse();
  }
}

abstract class _ScreenOtpSent implements AuthScreenState {
  const factory _ScreenOtpSent({
    required final String verificationId,
    required final String phoneNumber,
  }) = _$ScreenOtpSentImpl;

  String get verificationId;
  String get phoneNumber;

  /// Create a copy of AuthScreenState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ScreenOtpSentImplCopyWith<_$ScreenOtpSentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ScreenAuthenticatedImplCopyWith<$Res> {
  factory _$$ScreenAuthenticatedImplCopyWith(
    _$ScreenAuthenticatedImpl value,
    $Res Function(_$ScreenAuthenticatedImpl) then,
  ) = __$$ScreenAuthenticatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({UserEntity user});
}

/// @nodoc
class __$$ScreenAuthenticatedImplCopyWithImpl<$Res>
    extends _$AuthScreenStateCopyWithImpl<$Res, _$ScreenAuthenticatedImpl>
    implements _$$ScreenAuthenticatedImplCopyWith<$Res> {
  __$$ScreenAuthenticatedImplCopyWithImpl(
    _$ScreenAuthenticatedImpl _value,
    $Res Function(_$ScreenAuthenticatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthScreenState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? user = null}) {
    return _then(
      _$ScreenAuthenticatedImpl(
        null == user
            ? _value.user
            : user // ignore: cast_nullable_to_non_nullable
                  as UserEntity,
      ),
    );
  }
}

/// @nodoc

class _$ScreenAuthenticatedImpl implements _ScreenAuthenticated {
  const _$ScreenAuthenticatedImpl(this.user);

  @override
  final UserEntity user;

  @override
  String toString() {
    return 'AuthScreenState.authenticated(user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScreenAuthenticatedImpl &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(runtimeType, user);

  /// Create a copy of AuthScreenState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ScreenAuthenticatedImplCopyWith<_$ScreenAuthenticatedImpl> get copyWith =>
      __$$ScreenAuthenticatedImplCopyWithImpl<_$ScreenAuthenticatedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(String? message) loading,
    required TResult Function(String verificationId, String phoneNumber)
    otpSent,
    required TResult Function(UserEntity user) authenticated,
    required TResult Function() unauthenticated,
    required TResult Function(String message) error,
  }) {
    return authenticated(user);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(String? message)? loading,
    TResult? Function(String verificationId, String phoneNumber)? otpSent,
    TResult? Function(UserEntity user)? authenticated,
    TResult? Function()? unauthenticated,
    TResult? Function(String message)? error,
  }) {
    return authenticated?.call(user);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(String? message)? loading,
    TResult Function(String verificationId, String phoneNumber)? otpSent,
    TResult Function(UserEntity user)? authenticated,
    TResult Function()? unauthenticated,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (authenticated != null) {
      return authenticated(user);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ScreenInitial value) initial,
    required TResult Function(_ScreenLoading value) loading,
    required TResult Function(_ScreenOtpSent value) otpSent,
    required TResult Function(_ScreenAuthenticated value) authenticated,
    required TResult Function(_ScreenUnauthenticated value) unauthenticated,
    required TResult Function(_ScreenError value) error,
  }) {
    return authenticated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ScreenInitial value)? initial,
    TResult? Function(_ScreenLoading value)? loading,
    TResult? Function(_ScreenOtpSent value)? otpSent,
    TResult? Function(_ScreenAuthenticated value)? authenticated,
    TResult? Function(_ScreenUnauthenticated value)? unauthenticated,
    TResult? Function(_ScreenError value)? error,
  }) {
    return authenticated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ScreenInitial value)? initial,
    TResult Function(_ScreenLoading value)? loading,
    TResult Function(_ScreenOtpSent value)? otpSent,
    TResult Function(_ScreenAuthenticated value)? authenticated,
    TResult Function(_ScreenUnauthenticated value)? unauthenticated,
    TResult Function(_ScreenError value)? error,
    required TResult orElse(),
  }) {
    if (authenticated != null) {
      return authenticated(this);
    }
    return orElse();
  }
}

abstract class _ScreenAuthenticated implements AuthScreenState {
  const factory _ScreenAuthenticated(final UserEntity user) =
      _$ScreenAuthenticatedImpl;

  UserEntity get user;

  /// Create a copy of AuthScreenState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ScreenAuthenticatedImplCopyWith<_$ScreenAuthenticatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ScreenUnauthenticatedImplCopyWith<$Res> {
  factory _$$ScreenUnauthenticatedImplCopyWith(
    _$ScreenUnauthenticatedImpl value,
    $Res Function(_$ScreenUnauthenticatedImpl) then,
  ) = __$$ScreenUnauthenticatedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ScreenUnauthenticatedImplCopyWithImpl<$Res>
    extends _$AuthScreenStateCopyWithImpl<$Res, _$ScreenUnauthenticatedImpl>
    implements _$$ScreenUnauthenticatedImplCopyWith<$Res> {
  __$$ScreenUnauthenticatedImplCopyWithImpl(
    _$ScreenUnauthenticatedImpl _value,
    $Res Function(_$ScreenUnauthenticatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthScreenState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ScreenUnauthenticatedImpl implements _ScreenUnauthenticated {
  const _$ScreenUnauthenticatedImpl();

  @override
  String toString() {
    return 'AuthScreenState.unauthenticated()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScreenUnauthenticatedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(String? message) loading,
    required TResult Function(String verificationId, String phoneNumber)
    otpSent,
    required TResult Function(UserEntity user) authenticated,
    required TResult Function() unauthenticated,
    required TResult Function(String message) error,
  }) {
    return unauthenticated();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(String? message)? loading,
    TResult? Function(String verificationId, String phoneNumber)? otpSent,
    TResult? Function(UserEntity user)? authenticated,
    TResult? Function()? unauthenticated,
    TResult? Function(String message)? error,
  }) {
    return unauthenticated?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(String? message)? loading,
    TResult Function(String verificationId, String phoneNumber)? otpSent,
    TResult Function(UserEntity user)? authenticated,
    TResult Function()? unauthenticated,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (unauthenticated != null) {
      return unauthenticated();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ScreenInitial value) initial,
    required TResult Function(_ScreenLoading value) loading,
    required TResult Function(_ScreenOtpSent value) otpSent,
    required TResult Function(_ScreenAuthenticated value) authenticated,
    required TResult Function(_ScreenUnauthenticated value) unauthenticated,
    required TResult Function(_ScreenError value) error,
  }) {
    return unauthenticated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ScreenInitial value)? initial,
    TResult? Function(_ScreenLoading value)? loading,
    TResult? Function(_ScreenOtpSent value)? otpSent,
    TResult? Function(_ScreenAuthenticated value)? authenticated,
    TResult? Function(_ScreenUnauthenticated value)? unauthenticated,
    TResult? Function(_ScreenError value)? error,
  }) {
    return unauthenticated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ScreenInitial value)? initial,
    TResult Function(_ScreenLoading value)? loading,
    TResult Function(_ScreenOtpSent value)? otpSent,
    TResult Function(_ScreenAuthenticated value)? authenticated,
    TResult Function(_ScreenUnauthenticated value)? unauthenticated,
    TResult Function(_ScreenError value)? error,
    required TResult orElse(),
  }) {
    if (unauthenticated != null) {
      return unauthenticated(this);
    }
    return orElse();
  }
}

abstract class _ScreenUnauthenticated implements AuthScreenState {
  const factory _ScreenUnauthenticated() = _$ScreenUnauthenticatedImpl;
}

/// @nodoc
abstract class _$$ScreenErrorImplCopyWith<$Res> {
  factory _$$ScreenErrorImplCopyWith(
    _$ScreenErrorImpl value,
    $Res Function(_$ScreenErrorImpl) then,
  ) = __$$ScreenErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$ScreenErrorImplCopyWithImpl<$Res>
    extends _$AuthScreenStateCopyWithImpl<$Res, _$ScreenErrorImpl>
    implements _$$ScreenErrorImplCopyWith<$Res> {
  __$$ScreenErrorImplCopyWithImpl(
    _$ScreenErrorImpl _value,
    $Res Function(_$ScreenErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthScreenState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null}) {
    return _then(
      _$ScreenErrorImpl(
        null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$ScreenErrorImpl implements _ScreenError {
  const _$ScreenErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'AuthScreenState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScreenErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of AuthScreenState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ScreenErrorImplCopyWith<_$ScreenErrorImpl> get copyWith =>
      __$$ScreenErrorImplCopyWithImpl<_$ScreenErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(String? message) loading,
    required TResult Function(String verificationId, String phoneNumber)
    otpSent,
    required TResult Function(UserEntity user) authenticated,
    required TResult Function() unauthenticated,
    required TResult Function(String message) error,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(String? message)? loading,
    TResult? Function(String verificationId, String phoneNumber)? otpSent,
    TResult? Function(UserEntity user)? authenticated,
    TResult? Function()? unauthenticated,
    TResult? Function(String message)? error,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(String? message)? loading,
    TResult Function(String verificationId, String phoneNumber)? otpSent,
    TResult Function(UserEntity user)? authenticated,
    TResult Function()? unauthenticated,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ScreenInitial value) initial,
    required TResult Function(_ScreenLoading value) loading,
    required TResult Function(_ScreenOtpSent value) otpSent,
    required TResult Function(_ScreenAuthenticated value) authenticated,
    required TResult Function(_ScreenUnauthenticated value) unauthenticated,
    required TResult Function(_ScreenError value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ScreenInitial value)? initial,
    TResult? Function(_ScreenLoading value)? loading,
    TResult? Function(_ScreenOtpSent value)? otpSent,
    TResult? Function(_ScreenAuthenticated value)? authenticated,
    TResult? Function(_ScreenUnauthenticated value)? unauthenticated,
    TResult? Function(_ScreenError value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ScreenInitial value)? initial,
    TResult Function(_ScreenLoading value)? loading,
    TResult Function(_ScreenOtpSent value)? otpSent,
    TResult Function(_ScreenAuthenticated value)? authenticated,
    TResult Function(_ScreenUnauthenticated value)? unauthenticated,
    TResult Function(_ScreenError value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _ScreenError implements AuthScreenState {
  const factory _ScreenError(final String message) = _$ScreenErrorImpl;

  String get message;

  /// Create a copy of AuthScreenState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ScreenErrorImplCopyWith<_$ScreenErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
