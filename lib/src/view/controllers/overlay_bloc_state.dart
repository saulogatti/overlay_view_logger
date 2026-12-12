import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:overlay_view_logger/src/domain/entities/register_entitie.dart';
import 'package:overlay_view_logger/src/domain/result/error_obj.dart';

part 'overlay_bloc_state.freezed.dart';

/// {@category controllers}
/// Estados emitidos pelo `OverlayBloc` durante as operações do overlay.
@freezed
sealed class OverlayBlocState with _$OverlayBlocState {
  const factory error({required ErrorObj error}) = OverlayBlocStateError;
  const factory initial() = OverlayBlocStateInitial;
  const factory loading() = OverlayBlocStateLoading;
  const factory success({required List<RegisterEntity> registers}) =
      OverlayBlocStateSuccess;
}
