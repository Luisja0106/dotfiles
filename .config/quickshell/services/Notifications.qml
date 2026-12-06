pragma Singleton

import Quickshell
import Quickshell.Services.Notifications

Singleton {
  id: root
  
  readonly property var model: server.trackedNotifications
  readonly property var allNotifications: model ? model.values : []
  readonly property int notificationCount: allNotifications ? allNotifications.length : 0

  NotificationServer {
    id: server
    actionsSupported: true
    bodySupported: true
    imageSupported: true

    onNotification: n => {
      n.tracked = true
    }
  }

  function isCritical(notification) {
    return notification.urgency === NotificationUrgency.Critical
  }

  function isLow(notification) {
    return notification.urgency === NotificationUrgency.Low
  }

  function dismiss(notification) {
    notification?.dismiss()
  }

  function dismissAll() {
    for(const n of allNotifications) {
      n.dismiss()
    }
  }
}
