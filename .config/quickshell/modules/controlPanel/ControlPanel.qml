import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import Quickshell.Io
import qs.services
import qs.components.controlPanel.notifications

PanelWindow {
  id: controlPanel
  screen: Quickshell.screens.find(s => s.name === Hyprland.focusedMonitor?.name) ?? Quickshell.screens[0]
  exclusionMode: ExclusionMode.Ignore
  visible: ShellState.controlPanelOpen

  IpcHandler {
    target: "controlPanel"

    function toggle(): void { ShellState.controlPanelOpen = !ShellState.controlPanelOpen }
    function show(): void { ShellState.controlPanelOpen = true }
    function hide(): void { ShellState.controlPanelOpen = false }
  }

  anchors {
    top: true
    right: true
    bottom: true
  }
  
  margins {
    top: 55
    right: 20
    bottom: 20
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
