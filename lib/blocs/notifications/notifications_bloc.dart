import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/notification_model.dart';
import '../../services/local_data_service.dart';

// =============================================
// ===== Events =====
// =============================================

abstract class NotificationsEvent extends Equatable {
  const NotificationsEvent();
  @override
  List<Object?> get props => [];
}

class LoadNotifications extends NotificationsEvent {
  final String userId;
  const LoadNotifications(this.userId);
  @override
  List<Object?> get props => [userId];
}

class MarkAsRead extends NotificationsEvent {
  final String notificationId;
  const MarkAsRead(this.notificationId);
  @override
  List<Object?> get props => [notificationId];
}

class MarkAllAsRead extends NotificationsEvent {
  final String userId;
  const MarkAllAsRead(this.userId);
  @override
  List<Object?> get props => [userId];
}

class RefreshNotifications extends NotificationsEvent {
  final String userId;
  const RefreshNotifications(this.userId);
  @override
  List<Object?> get props => [userId];
}

// =============================================
// ===== States =====
// =============================================

abstract class NotificationsState extends Equatable {
  const NotificationsState();
  @override
  List<Object?> get props => [];
}

class NotificationsInitial extends NotificationsState {}

class NotificationsLoading extends NotificationsState {}

class NotificationsLoaded extends NotificationsState {
  final List<AppNotification> notifications;
  final int unreadCount;

  const NotificationsLoaded({
    required this.notifications,
    required this.unreadCount,
  });

  /// تجميع حسب اليوم
  Map<String, List<AppNotification>> get groupedByDay {
    final now = DateTime.now();
    final grouped = <String, List<AppNotification>>{};

    for (final n in notifications) {
      final diff = now.difference(n.createdAt);
      String day;
      if (diff.inDays == 0) {
        day = 'اليوم';
      } else if (diff.inDays == 1) {
        day = 'أمس';
      } else if (diff.inDays <= 7) {
        day = 'هذا الأسبوع';
      } else {
        day = 'أقدم';
      }
      grouped.putIfAbsent(day, () => []).add(n);
    }

    return grouped;
  }

  @override
  List<Object?> get props => [notifications.length, unreadCount];
}

class NotificationsError extends NotificationsState {
  final String message;
  const NotificationsError(this.message);
  @override
  List<Object?> get props => [message];
}

// =============================================
// ===== Bloc =====
// =============================================

class NotificationsBloc extends Bloc<NotificationsEvent, NotificationsState> {
  final LocalDataService _dataService;

  NotificationsBloc({LocalDataService? dataService})
    : _dataService = dataService ?? LocalDataService(),
      super(NotificationsInitial()) {
    on<LoadNotifications>(_onLoad);
    on<MarkAsRead>(_onMarkAsRead);
    on<MarkAllAsRead>(_onMarkAllAsRead);
    on<RefreshNotifications>(_onRefresh);
  }

  void _onLoad(LoadNotifications event, Emitter<NotificationsState> emit) {
    emit(NotificationsLoading());
    try {
      final notifications = _dataService.getNotificationsForUser(event.userId);
      final unreadCount = _dataService.getUnreadCount(event.userId);
      emit(
        NotificationsLoaded(
          notifications: notifications,
          unreadCount: unreadCount,
        ),
      );
    } catch (e) {
      emit(NotificationsError('فشل تحميل الإشعارات: $e'));
    }
  }

  void _onMarkAsRead(MarkAsRead event, Emitter<NotificationsState> emit) {
    _dataService.markNotificationAsRead(event.notificationId);
    // Refresh from current state
    if (state is NotificationsLoaded) {
      final current = state as NotificationsLoaded;
      final updated = current.notifications.map((n) {
        if (n.id == event.notificationId) {
          return n.copyWith(isRead: true);
        }
        return n;
      }).toList();
      emit(
        NotificationsLoaded(
          notifications: updated,
          unreadCount: updated.where((n) => !n.isRead).length,
        ),
      );
    }
  }

  void _onMarkAllAsRead(MarkAllAsRead event, Emitter<NotificationsState> emit) {
    _dataService.markAllNotificationsAsRead(event.userId);
    if (state is NotificationsLoaded) {
      final current = state as NotificationsLoaded;
      final updated = current.notifications
          .map((n) => n.copyWith(isRead: true))
          .toList();
      emit(NotificationsLoaded(notifications: updated, unreadCount: 0));
    }
  }

  void _onRefresh(
    RefreshNotifications event,
    Emitter<NotificationsState> emit,
  ) {
    final notifications = _dataService.getNotificationsForUser(event.userId);
    final unreadCount = _dataService.getUnreadCount(event.userId);
    emit(
      NotificationsLoaded(
        notifications: notifications,
        unreadCount: unreadCount,
      ),
    );
  }
}
