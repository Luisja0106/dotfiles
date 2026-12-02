import Quickshell
import Quickshell.Services.SystemTray
import Quickshell.Widgets
import QtQuick

IconImage {
  id: root

  required property SystemTrayItem modelData
  required property var trayRoot
  readonly property bool menuOpen: trayRoot.activeMenuIcon === root

  implicitSize: 16
  source: modelData.icon

  Loader {
    active: root.menuOpen && root.modelData.hasMenu
    sourceComponent: TrayMenu {
      target: root
      rootMenu: root.modelData.menu
      onCloseRequested: {
        if (root.trayRoot.activeMenuIcon === root) {
          root.trayRoot.activeMenuIcon = null
        }
      }
    }
  }

  function openMenu() {
    if (!root.modelData.hasMenu) return
    root.trayRoot.activeMenuIcon = root.menuOpen ? null : root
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
