import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/project_repository.dart';
import 'plans_state.dart';

/// Loads the plans list with progress.
class PlansCubit extends Cubit<PlansState> {
  PlansCubit(this._projects) : super(const PlansLoading());

  final ProjectRepository _projects;

  Future<void> load() async {
    emit(const PlansLoading());
    await refresh();
  }

  /// Re-fetches without a loading flash when data is already on screen.
  Future<void> refresh() async {
    try {
      final plans = await _projects.list(includeArchived: true);
      emit(PlansLoaded(plans));
    } on Failure catch (f) {
      if (state is! PlansLoaded) emit(PlansError(f.message));
    }
  }
}
