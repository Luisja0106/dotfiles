import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland
import qs.services

PopupWindow {
  id: mediaModal

  required property Item target
  required property bool isOpen

  signal closeRequested()

  implicitWidth: card.implicitWidth
  implicitHeight: card.implicitHeight + card.y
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
    id: card
    y: 12
    implicitWidth: 340

    radius: 24
    color: Theme.dark_9
    border.width: 1
    border.color: Theme.dark_7

    ColumnLayout {
      id: layout
      anchors {
        top: parent.top
        left: parent.left
        right: parent.right
        margins: 18
      }
      spacing: 14

      SourceSelect {
        Layout.fillWidth: true
      }

      TrackImg {
        Layout.alignment: Qt.AlignHCenter
      }

      TrackInfo {
        Layout.fillWidth: true
      }

      TrackProgress {
        Layout.fillWidth: true
      }

      MediaButtons {
        Layout.fillWidth: true
        Layout.topMargin: 4
      }
    }

    implicitHeight: layout.implicitHeight + 36
  }
}
