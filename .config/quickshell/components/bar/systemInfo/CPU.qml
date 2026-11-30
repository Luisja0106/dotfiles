import Quickshell
import Quickshell.Io
import QtQuick
import qs.services
import qs.components.bar.utils

import "../../../config/config.js" as Config

Rectangle {
  id: root

  color: Config.colors.dark_8
  implicitHeight: cpuRow.implicitHeight + 6
  implicitWidth: cpuRow.implicitWidth + 12
  radius: height / 2

  Row {
    id: cpuRow
    anchors.centerIn: parent
    spacing: 4

    BarText {
      text:"CPU"
      color: {
        if(SystemStats.cpuUsage >= 50 && SystemStats.cpuUsage < 80) return Config.colors.warning
        if(SystemStats.cpuUsage >= 80) return Config.colors.error
        return Config.colors.success
      }
    }
  
    BarText {
      text:SystemStats.cpuUsage + "%"
      color: Config.colors.fg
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
