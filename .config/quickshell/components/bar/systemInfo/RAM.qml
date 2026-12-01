import Quickshell
import Quickshell.Io
import QtQuick
import qs.services
import qs.components.bar.utils

import "../../../config/config.js" as Config

Rectangle {
  id: root

  color: Theme.dark_8
  implicitHeight: Config.bar.pillHeight
  implicitWidth: memRow.implicitWidth + 12
  radius: height / 2

  Row {
    id: memRow
    anchors.centerIn: parent
    spacing: 4

    BarText {
      text:"RAM"
      color: {
        if(SystemStats.memUsage >= 50 && SystemStats.memUsage < 80) return Theme.warning
        if(SystemStats.memUsage >= 80) return Theme.error
        return Theme.success
      }
    }
  
    BarText {
      text:SystemStats.memUsage + "%"
      color: Theme.fg
    }
  }

  MouseArea {
    anchors.fill: parent
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    onClicked: {
      Quickshell.execDetached(["ghostty", "--title=htop", "-e", "htop"])
    }
  }
}
