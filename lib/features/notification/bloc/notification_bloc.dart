import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'notification_event.dart';
import 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  List<Map<String, dynamic>> notifications = [
    {
      'title': 'Payment Successful',
      'description': 'Your payment of ₹00.00 to Netflix was successful',
      'time': '5 minutes ago',
      'icon': Icons.check_circle,
      'color': Colors.green,
      'isRead': false,
    },
    {
      'title': 'Low Balance Alert',
      'description': 'Your account balance is below ₹000. Please add funds.',
      'time': '30 minutes ago',
      'icon': Icons.warning,
      'color': Colors.orange,
      'isRead': false,
    },
    {
      'title': 'Money Received',
      'description': 'You received ₹00.00 from John Doe',
      'time': '2 hours ago',
      'icon': Icons.arrow_downward,
      'color': Colors.blue,
      'isRead': true,
    },
    {
      'title': 'Security Update',
      'description': 'Your password was changed successfully',
      'time': '1 day ago',
      'icon': Icons.security,
      'color': Colors.purple,
      'isRead': true,
    },
    {
      'title': 'Bill Reminder',
      'description': 'Your electricity bill is due on December 15, 2024',
      'time': '2 days ago',
      'icon': Icons.bolt,
      'color': Colors.amber,
      'isRead': true,
    },
    {
      'title': 'Promotion Available',
      'description': 'Get 20% cashback on your next 5 transactions',
      'time': '3 days ago',
      'icon': Icons.local_offer,
      'color': Colors.red,
      'isRead': true,
    },
  ];

  NotificationBloc() : super(NotificationInitialState()) {
    on<NotificationInitialEvent>(_onNotificationInitial);
    on<FetchNotificationsEvent>(_onFetchNotifications);
    on<MarkAsReadEvent>(_onMarkAsRead);
  }

  Future<void> _onNotificationInitial(
    NotificationInitialEvent event,
    Emitter<NotificationState> emit,
  ) async {
    emit(NotificationLoadedState(notifications));
  }

  Future<void> _onFetchNotifications(
    FetchNotificationsEvent event,
    Emitter<NotificationState> emit,
  ) async {
    emit(NotificationLoadingState());
    try {
      // TODO: Implement API call to fetch notifications
      await Future.delayed(const Duration(seconds: 1));
      emit(NotificationLoadedState(notifications));
    } catch (e) {
      emit(NotificationErrorState(e.toString()));
    }
  }

  Future<void> _onMarkAsRead(
    MarkAsReadEvent event,
    Emitter<NotificationState> emit,
  ) async {
    if (event.index >= 0 && event.index < notifications.length) {
      notifications[event.index]['isRead'] = true;
      emit(NotificationLoadedState(List.from(notifications)));
    }
  }
}
