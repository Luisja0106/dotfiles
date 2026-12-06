pragma Singleton

import Quickshell
import Quickshell.Services.Notifications

Singleton {
  id: root
  
  readonly property var allNotifications: server.trackedNotifications.values
  readonly property int notificationCount: allNotifications.length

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
