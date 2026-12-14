import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Controls
import qs.services
import qs.components.notifications

PanelWindow {
  id: root

  screen: {
    const focused = Hyprland.focusedMonitor
    if (focused) {
      for (const s of Quickshell.screens) {
        if (s.name === focused.name) return s
      }
    }
    return Quickshell.screens.length > 0 ? Quickshell.screens[0] : null
  }

  anchors {top: true; right: true}
  margins {top: 55; right: 20}

  implicitWidth: 400
  implicitHeight: list.height
  color: "transparent"
  visible: list.count > 0

  exclusionMode: ExclusionMode.Ignore

  readonly property real maxListHeight: (screen ? screen.height : 1080) - margins.top - 40

  ListView {
    id: list
    width: parent.width
    height: Math.min(contentHeight, root.maxListHeight)
    spacing: 10
    clip: true
    boundsBehavior: Flickable.StopAtBounds
    model: Notifications.model

    add: Transition {
      ParallelAnimation {
        NumberAnimation { property: "opacity"; from: 0; to: 1; duration: 180 }
        NumberAnimation { property: "x"; from: 60; to: 0; duration: 220; easing.type: Easing.OutCubic }
      }
    }

    remove: Transition {
      ParallelAnimation {
        NumberAnimation { property: "opacity"; to: 0; duration: 150 }
        NumberAnimation { property: "x"; to: 60; duration: 180; easing.type: Easing.InCubic }
      }
    }

    displaced: Transition {
      NumberAnimation { property: "y"; duration: 200; easing.type: Easing.OutCubic }
    }

    delegate: NotificationPopup {}

    ScrollBar.vertical: ScrollBar {}
  }
}
