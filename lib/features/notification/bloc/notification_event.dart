abstract class NotificationEvent {}

class NotificationInitialEvent extends NotificationEvent {}

class FetchNotificationsEvent extends NotificationEvent {}

class MarkAsReadEvent extends NotificationEvent {
  final int index;
  MarkAsReadEvent(this.index);
}
