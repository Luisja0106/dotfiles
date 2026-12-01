import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import QtQuick
import qs.components.bar.utils

import "../../../config/config.js" as Config

Rectangle {
  id: root

  property string submap
  property bool hovered: false
  readonly property bool isActive: (submap !== "") || hovered

  readonly property var icons: {
    "default": "",
    "gambit": ""
  }

  readonly property var colors: {
    "default": Config.colors.surface_variant,
    "gambit": Config.colors.urgent
  }

  readonly property var defaultIcon: ""

  opacity: isActive ? 1 : 0

  implicitWidth: submapText.implicitWidth + 12
  implicitHeight: submapText.implicitHeight + 6

  radius: height / 2

  color: colors[submap] || Config.colors.muted

  Behavior on opacity { NumberAnimation { duration: 80 } }
  Behavior on color { ColorAnimation { duration: 150 } }

  function updateSubmap(newSubmap) {
    const name = newSubmap.trim()

    submap = name === "default" ? "" : name
  }

  Connections {
    target: Hyprland

    function onRawEvent(event) {
      if(event.name !== "submap") return

      root.updateSubmap(event.data)
    }
  }

  Process {
    id: submapQuery
    command: ["hyprctl", "submap"]

    stdout: StdioCollector {
      onStreamFinished: root.updateSubmap(text)
    }
  }
  Component.onCompleted: submapQuery.running = true

  BarText {
    id: submapText
    anchors.centerIn: parent
    text: root.icons[submap] ?? root.defaultIcon
    color: Config.colors.fg
  }

  MouseArea {
    anchors.fill: parent
    hoverEnabled: true
    onContainsMouseChanged: root.hovered = containsMouse
  }
}
