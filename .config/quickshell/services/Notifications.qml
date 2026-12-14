pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick
import Quickshell.Services.Notifications

Singleton {
  id: root

  property bool dnd: false
  readonly property var model: server.trackedNotifications
  readonly property alias historyModel: history
  readonly property int maxHistory: 50
  ListModel { id: history }
  readonly property int notificationCount: history.count

  NotificationServer {
    id: server
    actionsSupported: true
    bodySupported: true
    imageSupported: true

    onNotification: n => {
      history.insert(0, {
        summary: n.summary || "",
        body: n.body || "",
        appName: n.appName || "",
        appIcon: n.appIcon || "",
        image: n.image || "",
        urgency: n.urgency ?? NotificationUrgency.Normal,
        time: Qt.formatDateTime(new Date(), "HH:mm")
      })
      if (history.count > root.maxHistory) {
        history.remove(history.count - 1)
      }
      if (!root.dnd) {
        n.tracked = true
      }
    }
  }

  function isCritical(notification) {
    return notification?.urgency === NotificationUrgency.Critical
  }

  function isLow(notification) {
    return notification?.urgency === NotificationUrgency.Low
  }

  function dismiss(notification) {
    notification?.dismiss()
  }

  function cleanHistoryNotification(index){
    history.remove(index)
  }

  function clearAllHistoryNotifications(){
    history.clear()
  }

  function toggleDnd() {
    dnd = !dnd
    if (dnd) {
      for (const n of [...server.trackedNotifications.values]) {
        n.tracked = false
      }
    }
  }

  IpcHandler {
    target: "notifications"

    function toggleDnd(): void {
      root.toggleDnd()
    }
  }
}
