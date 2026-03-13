import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/bid_model.dart';
import '../../services/local_data_service.dart';

// =============================================
// ===== Events =====
// =============================================

abstract class BidsEvent extends Equatable {
  const BidsEvent();
  @override
  List<Object?> get props => [];
}

class LoadBidsForProject extends BidsEvent {
  final String projectId;
  const LoadBidsForProject(this.projectId);
  @override
  List<Object?> get props => [projectId];
}

class SortBids extends BidsEvent {
  final String sortBy; // الأحدث، الأقل سعراً، الأعلى تقييماً
  const SortBids(this.sortBy);
  @override
  List<Object?> get props => [sortBy];
}

class AcceptBid extends BidsEvent {
  final String projectId;
  final String bidId;
  const AcceptBid(this.projectId, this.bidId);
  @override
  List<Object?> get props => [projectId, bidId];
}

class RejectBid extends BidsEvent {
  final String projectId;
  final String bidId;
  const RejectBid(this.projectId, this.bidId);
  @override
  List<Object?> get props => [projectId, bidId];
}

class RefreshBids extends BidsEvent {
  final String projectId;
  const RefreshBids(this.projectId);
  @override
  List<Object?> get props => [projectId];
}

// =============================================
// ===== States =====
// =============================================

abstract class BidsState extends Equatable {
  const BidsState();
  @override
  List<Object?> get props => [];
}

class BidsInitial extends BidsState {}

class BidsLoading extends BidsState {}

class BidsLoaded extends BidsState {
  final List<Bid> bids;
  final String sortBy;
  final bool hasAccepted;

  const BidsLoaded({
    required this.bids,
    this.sortBy = 'الأحدث',
    this.hasAccepted = false,
  });

  List<Bid> get sortedBids {
    final sorted = bids.toList();
    switch (sortBy) {
      case 'الأقل سعراً':
        sorted.sort((a, b) => a.priceOffer.compareTo(b.priceOffer));
        break;
      case 'الأعلى تقييماً':
        sorted.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      default: // الأحدث
        sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    }
    return sorted;
  }

  @override
  List<Object?> get props => [bids.length, sortBy, hasAccepted];
}

class BidActionSuccess extends BidsState {
  final String bidId;
  final BidStatus action;
  const BidActionSuccess(this.bidId, this.action);
  @override
  List<Object?> get props => [bidId, action];
}

class BidsError extends BidsState {
  final String message;
  const BidsError(this.message);
  @override
  List<Object?> get props => [message];
}

// =============================================
// ===== Bloc =====
// =============================================

class BidsBloc extends Bloc<BidsEvent, BidsState> {
  final LocalDataService _dataService;
  String _currentSort = 'الأحدث';
  String _currentProjectId = '';

  BidsBloc({LocalDataService? dataService})
    : _dataService = dataService ?? LocalDataService(),
      super(BidsInitial()) {
    on<LoadBidsForProject>(_onLoadBids);
    on<SortBids>(_onSortBids);
    on<AcceptBid>(_onAcceptBid);
    on<RejectBid>(_onRejectBid);
    on<RefreshBids>(_onRefreshBids);
  }

  void _onLoadBids(LoadBidsForProject event, Emitter<BidsState> emit) {
    _currentProjectId = event.projectId;
    emit(BidsLoading());
    try {
      final bids = _dataService.getBidsForProject(event.projectId);
      final hasAccepted = _dataService.hasAcceptedBid(event.projectId);
      emit(
        BidsLoaded(bids: bids, sortBy: _currentSort, hasAccepted: hasAccepted),
      );
    } catch (e) {
      emit(BidsError('فشل تحميل العروض: $e'));
    }
  }

  void _onSortBids(SortBids event, Emitter<BidsState> emit) {
    _currentSort = event.sortBy;
    if (_currentProjectId.isNotEmpty) {
      final bids = _dataService.getBidsForProject(_currentProjectId);
      final hasAccepted = _dataService.hasAcceptedBid(_currentProjectId);
      emit(
        BidsLoaded(bids: bids, sortBy: _currentSort, hasAccepted: hasAccepted),
      );
    }
  }

  void _onAcceptBid(AcceptBid event, Emitter<BidsState> emit) {
    try {
      _dataService.acceptBid(event.projectId, event.bidId);
      emit(BidActionSuccess(event.bidId, BidStatus.accepted));
      // إعادة تحميل العروض
      add(LoadBidsForProject(event.projectId));
    } catch (e) {
      emit(BidsError('فشل قبول العرض: $e'));
    }
  }

  void _onRejectBid(RejectBid event, Emitter<BidsState> emit) {
    try {
      _dataService.rejectBid(event.projectId, event.bidId);
      emit(BidActionSuccess(event.bidId, BidStatus.rejected));
      // إعادة تحميل العروض
      add(LoadBidsForProject(event.projectId));
    } catch (e) {
      emit(BidsError('فشل رفض العرض: $e'));
    }
  }

  void _onRefreshBids(RefreshBids event, Emitter<BidsState> emit) {
    _currentProjectId = event.projectId;
    final bids = _dataService.getBidsForProject(event.projectId);
    final hasAccepted = _dataService.hasAcceptedBid(event.projectId);
    emit(
      BidsLoaded(bids: bids, sortBy: _currentSort, hasAccepted: hasAccepted),
    );
  }
}
