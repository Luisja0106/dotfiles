import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

import "../../config/config.js" as Config


PanelWindow {
  anchors.top: true
  anchors.left: true
  anchors.right: true
  implicitHeight: Config.bar.height
  color: Config.colors.bg

  Text {
    anchors.centerIn: parent
    text: "Fast change, work?"
    color: Config.colors.fg
    font.pixelSize: 18
  }
}
