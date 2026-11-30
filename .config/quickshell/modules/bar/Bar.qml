import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import qs.components.bar.clock
import qs.components.bar.systemInfo
import qs.components.bar.workspaces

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

    border {
      width: 1
      color: Config.colors.accent
    }

    RowLayout {
      anchors.fill: parent
      anchors.margins: 8

      Workspaces {}

      Item {
        Layout.fillWidth: true
      }

      Clock {}

      Item {
        Layout.fillWidth: true
      }

      SystemInfo {}
    }
  }
}
