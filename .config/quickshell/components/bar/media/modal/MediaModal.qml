import Quickshell
import QtQuick
import Quickshell.Hyprland
import qs.services

PopupWindow {
  id: mediaModal
  required property Item target
  required property bool isOpen

  signal closeRequested()

  implicitWidth: modal.implicitWidth
  implicitHeight: modal.implicitHeight + modal.y
  color: "transparent"

  HyprlandFocusGrab {
    active: mediaModal.isOpen
    windows: [mediaModal]
    onCleared: mediaModal.closeRequested()
  }

  anchor {
    item: target
    edges: Edges.Bottom
    gravity: Edges.Bottom
  }
  visible: isOpen

  Rectangle {
    id: modal
    y: 12
    implicitWidth: 400
    implicitHeight: 300
    radius: 24
    color: Theme.dark_9
  }
}
