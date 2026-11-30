import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick

import "../../config/config.js" as Config

Rectangle {
  id: workspaces
  color: Config.colors.surface
  radius: height / 2
  implicitHeight: parent.height
  implicitWidth: workspaceRow.implicitWidth + 12


  readonly property var workspacesIds: {
    const ids = [1, 2, 3, 4 , 5]

    for (const w of Hyprland.workspaces.values) {
      if (w.id > 0 && !ids.includes(w.id)){
        ids.push(w.id)
      }
    }
    return ids.sort((a,b) => a - b)
  }

  Row {
    id: workspaceRow
    anchors.centerIn: parent
    spacing: 6

    Repeater {
      model: workspaces.workspacesIds

      delegate: Rectangle {
        id: dot
        
        required property int modelData
        property var ws: Hyprland.workspaces.values.find(w => w.id === modelData)
        property bool isCurrentWorkspace: ws?.focused ?? false
        property bool isUrgentWorkspace: ws?.urgent ?? false

        anchors.verticalCenter: parent.verticalCenter
        width: isCurrentWorkspace ? 30 : 10
        height: isCurrentWorkspace ? 15 : 10
        radius: height / 2

        color: {
          if(isCurrentWorkspace) return Config.colors.accent
          if(isUrgentWorkspace) return Config.colors.urgent
          if(ws) return Config.colors.highlight
          return Config.colors.muted
        }

        Text {
          anchors.centerIn: parent
          visible: dot.isCurrentWorkspace
          text: dot.modelData.toString()
          font {
            pixelSize: 14
            bold: true
            family: Config.bar.fontFamily
          }
        }
        MouseArea {
          anchors {
            fill: parent
            margins: -3
          }
          cursorShape: Qt.PointingHandCursor
          onClicked: Hyprland.dispatch(`hl.dsp.focus({workspace = "${dot.modelData.toString()}"})`)
        }
      }
    }
  }
}

