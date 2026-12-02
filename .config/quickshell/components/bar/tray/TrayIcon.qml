import Quickshell
import Quickshell.Services.SystemTray
import Quickshell.Widgets
import QtQuick

IconImage {
  id: root

  required property SystemTrayItem modelData

  implicitSize: 16
  source: modelData.icon

  QsMenuAnchor {
    id: menuAnchor
    menu: root.modelData.menu
    anchor.item: root
    anchor.edges: Edges.Bottom
    anchor.gravity: Edges.Bottom
  }

  function openMenu() {
    if (root.modelData.hasMenu) menuAnchor.open()
  }

  MouseArea {
    anchors.fill: parent
    acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
    cursorShape: Qt.PointingHandCursor

    onClicked: mouse => {
      if(mouse.button === Qt.RightButton || root.modelData.onlyMenu) {
        if(root.modelData.hasMenu) root.openMenu()
        return
      }
      if(mouse.button === Qt.MiddleButton) {
        root.modelData.secondaryActivate()
        return
      }
      root.modelData.activate()
    }
  }
}
