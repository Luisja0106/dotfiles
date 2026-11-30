import Quickshell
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
      model: ScriptModel {
        values:  workspaces.workspacesIds
      }

      delegate: WorkspaceDot {}
    }
  }
}

