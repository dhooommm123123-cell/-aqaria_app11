import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/project_model.dart';
import '../../models/bid_model.dart';
import '../../services/local_data_service.dart';

// =============================================
// ===== Events =====
// =============================================

abstract class ProjectsEvent extends Equatable {
  const ProjectsEvent();
  @override
  List<Object?> get props => [];
}

class LoadOpenProjects extends ProjectsEvent {}

class LoadClientProjects extends ProjectsEvent {
  final String clientId;
  const LoadClientProjects(this.clientId);
  @override
  List<Object?> get props => [clientId];
}

class CreateProject extends ProjectsEvent {
  final Project project;
  const CreateProject(this.project);
  @override
  List<Object?> get props => [project.id];
}

class SubmitBidEvent extends ProjectsEvent {
  final Bid bid;
  const SubmitBidEvent(this.bid);
  @override
  List<Object?> get props => [bid.id];
}

class AcceptBidEvent extends ProjectsEvent {
  final String projectId;
  final String bidId;
  const AcceptBidEvent(this.projectId, this.bidId);
  @override
  List<Object?> get props => [projectId, bidId];
}

class RejectBidEvent extends ProjectsEvent {
  final String projectId;
  final String bidId;
  const RejectBidEvent(this.projectId, this.bidId);
  @override
  List<Object?> get props => [projectId, bidId];
}

class FilterProjects extends ProjectsEvent {
  final String category;
  const FilterProjects(this.category);
  @override
  List<Object?> get props => [category];
}

class SearchProjects extends ProjectsEvent {
  final String query;
  const SearchProjects(this.query);
  @override
  List<Object?> get props => [query];
}

class RefreshProjects extends ProjectsEvent {}

// =============================================
// ===== States =====
// =============================================

abstract class ProjectsState extends Equatable {
  const ProjectsState();
  @override
  List<Object?> get props => [];
}

class ProjectsInitial extends ProjectsState {}

class ProjectsLoading extends ProjectsState {}

class ProjectsLoaded extends ProjectsState {
  final List<Project> projects;
  final String filterCategory;
  final String searchQuery;

  const ProjectsLoaded({
    required this.projects,
    this.filterCategory = 'الجميع',
    this.searchQuery = '',
  });

  List<Project> get filteredProjects {
    var result = projects.toList();

    if (filterCategory != 'الجميع') {
      result = result.where((p) => p.category == filterCategory).toList();
    }

    if (searchQuery.isNotEmpty) {
      result = result
          .where(
            (p) =>
                p.title.contains(searchQuery) ||
                p.city.contains(searchQuery) ||
                p.neighborhood.contains(searchQuery) ||
                p.ownerName.contains(searchQuery),
          )
          .toList();
    }

    return result;
  }

  @override
  List<Object?> get props => [projects.length, filterCategory, searchQuery];
}

class ProjectCreated extends ProjectsState {
  final String projectId;
  const ProjectCreated(this.projectId);
  @override
  List<Object?> get props => [projectId];
}

class BidSubmitted extends ProjectsState {
  final String bidId;
  const BidSubmitted(this.bidId);
  @override
  List<Object?> get props => [bidId];
}

class BidDecisionMade extends ProjectsState {
  final String bidId;
  final BidStatus decision;
  const BidDecisionMade(this.bidId, this.decision);
  @override
  List<Object?> get props => [bidId, decision];
}

class ProjectsError extends ProjectsState {
  final String message;
  const ProjectsError(this.message);
  @override
  List<Object?> get props => [message];
}

// =============================================
// ===== Bloc =====
// =============================================

class ProjectsBloc extends Bloc<ProjectsEvent, ProjectsState> {
  final LocalDataService _dataService;

  String _currentFilter = 'الجميع';
  String _currentSearch = '';

  ProjectsBloc({LocalDataService? dataService})
    : _dataService = dataService ?? LocalDataService(),
      super(ProjectsInitial()) {
    on<LoadOpenProjects>(_onLoadOpenProjects);
    on<LoadClientProjects>(_onLoadClientProjects);
    on<CreateProject>(_onCreateProject);
    on<SubmitBidEvent>(_onSubmitBid);
    on<AcceptBidEvent>(_onAcceptBid);
    on<RejectBidEvent>(_onRejectBid);
    on<FilterProjects>(_onFilterProjects);
    on<SearchProjects>(_onSearchProjects);
    on<RefreshProjects>(_onRefreshProjects);
  }

  void _onLoadOpenProjects(
    LoadOpenProjects event,
    Emitter<ProjectsState> emit,
  ) {
    emit(ProjectsLoading());
    try {
      final projects = _dataService.openProjects;
      emit(
        ProjectsLoaded(
          projects: projects,
          filterCategory: _currentFilter,
          searchQuery: _currentSearch,
        ),
      );
    } catch (e) {
      emit(ProjectsError('فشل تحميل المشاريع: $e'));
    }
  }

  void _onLoadClientProjects(
    LoadClientProjects event,
    Emitter<ProjectsState> emit,
  ) {
    emit(ProjectsLoading());
    try {
      final projects = _dataService.getClientProjects(event.clientId);
      emit(
        ProjectsLoaded(
          projects: projects,
          filterCategory: _currentFilter,
          searchQuery: _currentSearch,
        ),
      );
    } catch (e) {
      emit(ProjectsError('فشل تحميل المشاريع: $e'));
    }
  }

  void _onCreateProject(CreateProject event, Emitter<ProjectsState> emit) {
    try {
      final id = _dataService.addProject(event.project);
      emit(ProjectCreated(id));
      // إعادة تحميل المشاريع
      add(LoadOpenProjects());
    } catch (e) {
      emit(ProjectsError('فشل إنشاء المشروع: $e'));
    }
  }

  void _onSubmitBid(SubmitBidEvent event, Emitter<ProjectsState> emit) {
    try {
      final id = _dataService.addBid(event.bid);
      emit(BidSubmitted(id));
    } catch (e) {
      emit(ProjectsError('فشل تقديم العرض: $e'));
    }
  }

  void _onAcceptBid(AcceptBidEvent event, Emitter<ProjectsState> emit) {
    try {
      _dataService.acceptBid(event.projectId, event.bidId);
      emit(BidDecisionMade(event.bidId, BidStatus.accepted));
    } catch (e) {
      emit(ProjectsError('فشل قبول العرض: $e'));
    }
  }

  void _onRejectBid(RejectBidEvent event, Emitter<ProjectsState> emit) {
    try {
      _dataService.rejectBid(event.projectId, event.bidId);
      emit(BidDecisionMade(event.bidId, BidStatus.rejected));
    } catch (e) {
      emit(ProjectsError('فشل رفض العرض: $e'));
    }
  }

  void _onFilterProjects(FilterProjects event, Emitter<ProjectsState> emit) {
    _currentFilter = event.category;
    final projects = _dataService.openProjects;
    emit(
      ProjectsLoaded(
        projects: projects,
        filterCategory: _currentFilter,
        searchQuery: _currentSearch,
      ),
    );
  }

  void _onSearchProjects(SearchProjects event, Emitter<ProjectsState> emit) {
    _currentSearch = event.query;
    final projects = _dataService.openProjects;
    emit(
      ProjectsLoaded(
        projects: projects,
        filterCategory: _currentFilter,
        searchQuery: _currentSearch,
      ),
    );
  }

  void _onRefreshProjects(RefreshProjects event, Emitter<ProjectsState> emit) {
    final projects = _dataService.openProjects;
    emit(
      ProjectsLoaded(
        projects: projects,
        filterCategory: _currentFilter,
        searchQuery: _currentSearch,
      ),
    );
  }
}
