import Quickshell
import Quickshell.Services.SystemTray
import Quickshell.Widgets
import QtQuick
import qs.components.bar.utils

import "../../../config/config.js" as Config

IconImage {
  id: root

  required property SystemTrayItem modelData

  implicitSize: 16
  source: modelData.icon

  function openMenu() {
    const window = root.QsWindow.window
    const position = window.contentItem.mapFromItem(root, 0, root.height)
    modelData.display(window, position.x, position.y)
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
