import QtQuick
import QtQuick.Layouts
import qs.services

import "../../config/config.js" as Config

Rectangle {

  implicitWidth: parent.implicitWidth
  implicitHeight: 380

  ColumnLayout {
    id: column
    anchors.fill: parent
    anchors.margins: 12
    spacing: 10

    RowLayout {
      Layout.fillWidth: true
      Text {
        Layout.fillWidth: true
        text: "Notifications"
        color: Theme.highlight
        font.family: Config.bar.fontFamily
        font.pixelSize: Config.bar.fontSize + 2
        font.bold: true
      }

      Text {
        Layout.fillWidth: true
        text: "Clear all"
        visible: Notifications.notificationCount > 0
        color: Theme.error
        font.family: Config.bar.fontFamily
        font.pixelSize: Config.bar.fontSize - 1

        MouseArea {
          anchors.fill: parent
          onClicked: Notifications.clearAllHistoryNotifications()
        }
      }
    }
  }
}
