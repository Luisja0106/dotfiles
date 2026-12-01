import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import qs.components.bar.clock
import qs.components.bar.systemInfo
import qs.components.bar.workspaces
import qs.components.bar.volume

import "../../config/config.js" as Config


PanelWindow {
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
    color: Config.colors.dark_9
    radius: 2
    border {
      width: 2
      color: Config.colors.dark_7
    }

    RowLayout {
      anchors.fill: parent
      anchors.margins: 8
      spacing: 6

      Workspaces {}

      Item {
        Layout.fillWidth: true
      }

      VolumeManager {} 
      SystemInfo {}
    }
    Clock {
      anchors.centerIn: parent
    }
  }
}
