import Quickshell
import QtQuick
import QtQuick.Layouts
import qs.services
import qs.components.notifications

PanelWindow {
  id: root

  anchors {top: true; right: true}
  margins {top: 55; right: 20}

  implicitWidth: 400
  implicitHeight: Math.max(1, column.implicitHeight)
  color: "transparent"

  exclusionMode: ExclusionMode.Ignore

  ColumnLayout {
    id: column
    width: parent.width
    spacing: 10

    Repeater {
      model: Notifications.allNotifications

      delegate: NotificationPopup {}
    }
  }
}
