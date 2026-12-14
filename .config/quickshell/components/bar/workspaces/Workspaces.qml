import Quickshell
import Quickshell.Hyprland
import QtQuick
import qs.services

import "../../../config/config.js" as Config

Rectangle {
  id: workspaces
  color: Theme.surface
  radius: height / 2
  implicitHeight: Config.bar.pillHeight
  implicitWidth: workspaceRow.implicitWidth + 12



  readonly property var workspaceMap: {
    const map = {}
    for (const w of Hyprland.workspaces.values) {
      map[w.id] = w
    }
    return map
  }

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

  function focusWorkspace(id) {
    Hyprland.dispatch(`hl.dsp.focus({ workspace = "${id}" })`)
  }

  function stepWorkspace(step) {
    const position = workspacesIds.indexOf(Hyprland.focusedWorkspace?.id)
    if (position === -1) return
  
    const lastPosition = workspacesIds.length - 1
    const target = Math.max(0, Math.min(lastPosition, position + step))
  
    if (target !== position) focusWorkspace(workspacesIds[target])
  }
  
  WheelHandler {
    property int accumulated: 0
    acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
 
    onWheel: event => {
      accumulated += event.angleDelta.y
      if (Math.abs(accumulated) < 120) return
 
      workspaces.stepWorkspace(accumulated > 0 ? -1 : 1)
      accumulated = 0
    }
  }
}

