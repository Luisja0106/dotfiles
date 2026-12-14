import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import Quickshell.Io
import qs.services
import qs.components.controlPanel

import "../../config/config.js" as Config

PanelWindow {
  property bool centerOpen: false
  id: controlPanel
  screen: Quickshell.screens.find(s => s.name === Hyprland.focusedMonitor?.name) ?? Quickshell.screens[0]
  exclusionMode: ExclusionMode.Ignore
  visible: centerOpen

  IpcHandler {
    target: "controlPanel"

    function toggle(): void {controlPanel.centerOpen = !controlPanel.centerOpen}
    function show(): void { controlPanel.centerOpen = true}
    function hide(): void { controlPanel.centerOpen = false}
  }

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

    ColumnLayout {
      id: column
      anchors.fill: parent
      anchors.margins: 12
      spacing: 10

      NotificationHistory {
        Layout.fillWidth: true
        Layout.preferredHeight: 380
      }

      Item {
        Layout.fillHeight: true
      }
    }
  }

}
