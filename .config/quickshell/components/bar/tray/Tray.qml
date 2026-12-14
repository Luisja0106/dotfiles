import Quickshell
import Quickshell.Services.SystemTray
import QtQuick
import qs.components.bar.utils
import qs.components.utils
import qs.services

import "../../../config/config.js" as Config

Rectangle {
  id: root
  property var activeMenuIcon: null
  implicitHeight: Config.bar.pillHeight
  implicitWidth: contentRow.implicitWidth + 12
  radius: height / 2
  color: Theme.surface

  HoverHandler {
    id: hover
  }

  Row{
    id: contentRow
    spacing: 4
    anchors.centerIn: parent

    Item {
      clip: true
      visible: implicitWidth > 0
      implicitWidth: (hover.hovered || root.activeMenuIcon !== null) ? trayIcons.implicitWidth : 0
      implicitHeight: trayIcons.implicitHeight
      anchors.verticalCenter: parent.verticalCenter

      Behavior on implicitWidth { 
        NumberAnimation { 
          duration: 300 
          easing.type: Easing.OutCubic
        } 
      }

      Row {
        id: trayIcons
        anchors.right: parent.right
        spacing: 10

        Repeater {
          model: SystemTray.items
          delegate: TrayIcon { trayRoot: root }
        }
      }
    }
    PhosphorIcon {
      anchors.verticalCenter: parent.verticalCenter
      icon: "\uE204"
      type: "fill"
      color: Theme.highlight
    }
  }
}
