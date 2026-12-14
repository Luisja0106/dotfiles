import QtQuick
import qs.components.bar.utils
import qs.components.utils
import qs.services

import "../../../config/config.js" as Config

Rectangle {
  id: root

  readonly property int count: Notifications.notificationCount
  readonly property bool isOpen: ShellState.controlPanelOpen
  readonly property bool dnd: Notifications.dnd

  implicitHeight: Config.bar.pillHeight
  implicitWidth: 28
  radius: height / 2
  color: isOpen ? Theme.dark_7 : Theme.surface
  border.width: isOpen ? 1 : 0
  border.color: Theme.accent

  PhosphorIcon {
    anchors.centerIn: parent
    icon: root.dnd ? "\uE0D4" : "\uE0CE"
    size: 16
    type: "fill"
    color: root.dnd ? Theme.muted : (root.isOpen ? Theme.accent : Theme.highlight)
  }

  Rectangle {
    visible: root.count > 0
    z: 1
    height: 14
    width: Math.max(height, badgeText.implicitWidth + 6)
    radius: height / 2
    color: root.dnd ? Theme.muted : Theme.urgent

    anchors {
      top: parent.top
      right: parent.right
      topMargin: -4
      rightMargin: -4
    }

    Text {
      id: badgeText
      anchors.centerIn: parent
      text: root.count > 9 ? "9+" : root.count.toString()
      color: Theme.white
      font.family: Config.bar.fontFamily
      font.pixelSize: 9
      font.bold: true
    }
  }

  MouseArea {
    id: mouse
    anchors.fill: parent
    hoverEnabled: true
    acceptedButtons: Qt.LeftButton | Qt.RightButton
    cursorShape: Qt.PointingHandCursor

    onClicked: event => {
      if (event.button === Qt.RightButton) {
        Notifications.toggleDnd()
      } else if (event.button === Qt.LeftButton) {
        ShellState.controlPanelOpen = !ShellState.controlPanelOpen
      }
    }
  }

  Tooltip {
    target: root
    shown: mouse.containsMouse
    text: mouse.containsMouse
      ? `Notifications: ${root.count} | DND: ${root.dnd ? "On" : "Off"}`
      : ""
  }
}
