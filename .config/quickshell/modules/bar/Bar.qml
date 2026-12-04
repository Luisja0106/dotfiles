import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import qs.components.bar.sections
import qs.services

import "../../config/config.js" as Config


PanelWindow {
  id: barWindow

  screen: Quickshell.screens.find(s => s.name === Hyprland.focusedMonitor?.name) ?? Quickshell.screens[0]

  anchors {
    top: true
    right: true
    left: true
  }
  margins {
    top: 10
    left: 20
    right: 20
  }
  implicitHeight: Config.bar.height
  color: "transparent"
  Rectangle {
    anchors.fill: parent
    color: Theme.dark_9
    radius: 2
    border {
      width: 2
      color: Theme.dark_7
    }

    RowLayout {
      anchors.fill: parent
      anchors.margins: 8
      spacing: 6

      LeftSection {}
      Item {
        Layout.fillWidth: true
      }

      RightSection {}
    }
    CenterSection {
      anchors.centerIn: parent
    }
  }
}
