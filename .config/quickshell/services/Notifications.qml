pragma Singleton

import Quickshell
import QtQuick
import Quickshell.Services.Notifications

Singleton {
  id: root
  
  readonly property var model: server.trackedNotifications
  readonly property alias historyModel: history
  ListModel { id: history }
  readonly property var allNotifications: {
    const resu = []
    const total = history.count
    if (total <= 0) return []
    for (let i = 0; i < total; i++) {
      resu.push(history.get(i))
    }
    return resu
  }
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
      n.tracked = true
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
}
