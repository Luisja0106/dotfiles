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
      console.log("Notification received:", n.appName, n.summary, n.body)
      n.tracked = true
    }
  }
}
