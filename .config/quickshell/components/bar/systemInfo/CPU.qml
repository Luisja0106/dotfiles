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
  implicitWidth: cpuRow.implicitWidth + 12
  radius: height / 2

  Row {
    id: cpuRow
    anchors.centerIn: parent
    spacing: 4

    BarText {
      text:"CPU"
      color: {
        if(SystemStats.cpuUsage >= 50 && SystemStats.cpuUsage < 80) return Theme.warning
        if(SystemStats.cpuUsage >= 80) return Theme.error
        return Theme.success
      }
    }
  
    BarText {
      text:SystemStats.cpuUsage + "%"
      color: Theme.fg
    }
  }
  
  MouseArea {
    anchors.fill: parent
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    onClicked: {
      Quickshell.execDetached(["ghostty", "--title=btop", "-e", "btop"])
    }
  }

}
