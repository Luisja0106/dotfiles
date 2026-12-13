import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import qs.services

import "../../config/config.js" as Config

PanelWindow {
  id: controlPanel
  screen: Quickshell.screens.find(s => s.name === Hyprland.focusedMonitor?.name) ?? Quickshell.screens[0]
  exclusionMode: ExclusionMode.Ignore

  anchors {
    top: true
    right: true
    bottom: true
  }
  
  margins {
    top: 55
    right: 20
    bottom: 10
  }

  implicitWidth: 400
  color: "transparent"

  Rectangle {
    anchors.fill: parent
    color: Theme.dark_8
    border.width: 2
    border.color: Theme.accent
  }

}
