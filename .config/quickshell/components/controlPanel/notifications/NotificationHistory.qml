import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import qs.services

import "../../../config/config.js" as Config

Rectangle {
  id: root
  implicitHeight: 380
  color: Theme.dark_9
  border.width: 1
  border.color: Theme.dark_7
  radius: 4

  ColumnLayout {
    id: column
    anchors.fill: parent
    anchors.margins: 12
    spacing: 10

    RowLayout {
      Layout.fillWidth: true
      Text {
        Layout.fillWidth: true
        text: "Notifications" + (Notifications.notificationCount > 0 ? " (" + Notifications.notificationCount + ")" : "")
        color: Theme.highlight
        font.family: Config.bar.fontFamily
        font.pixelSize: Config.bar.fontSize + 2
        font.bold: true
      }

      Text {
        text: "Clear all"
        visible: Notifications.notificationCount > 0
        color: clearMouse.containsMouse ? Theme.urgent : Theme.error
        font.family: Config.bar.fontFamily
        font.pixelSize: Config.bar.fontSize - 1

        MouseArea {
          id: clearMouse
          anchors.fill: parent
          hoverEnabled: true
          cursorShape: Qt.PointingHandCursor
          onClicked: Notifications.clearAllHistoryNotifications()
        }
      }
    }

    Item {
      Layout.fillWidth: true
      Layout.fillHeight: true

      Text {
        anchors.centerIn: parent
        visible: Notifications.notificationCount === 0
        text: "No notifications"
        color: Theme.muted
        font.family: Config.bar.fontFamily
        font.pixelSize: Config.bar.fontSize - 1
      }

      ListView {
        id: list
        anchors.fill: parent
        visible: Notifications.notificationCount > 0
        spacing: 8
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        model: Notifications.historyModel

        add: Transition {
          ParallelAnimation {
            NumberAnimation { property: "opacity"; from: 0; to: 1; duration: 180 }
            NumberAnimation { property: "x"; from: 30; to: 0; duration: 200; easing.type: Easing.OutCubic }
          }
        }

        remove: Transition {
          ParallelAnimation {
            NumberAnimation { property: "opacity"; to: 0; duration: 150 }
            NumberAnimation { property: "x"; to: 30; duration: 180; easing.type: Easing.InCubic }
          }
        }

        displaced: Transition {
          NumberAnimation { property: "y"; duration: 180; easing.type: Easing.OutCubic }
        }

        delegate: NotificationHistoryItem {}

        ScrollBar.vertical: ScrollBar {
          policy: ScrollBar.AsNeeded
        }
      }
    }
  }
}
