import Quickshell
import Quickshell.Io
import QtQuick
import qs.services
import qs.components.bar.utils

import "../../../config/config.js" as Config

Rectangle {
  id: root

  color: Config.colors.dark_8
  implicitHeight: memRow.implicitHeight + 6
  implicitWidth: memRow.implicitWidth + 12
  radius: height / 2

  Row {
    id: memRow
    anchors.centerIn: parent
    spacing: 4

    BarText {
      text:"RAM"
      color: {
        if(SystemStats.memUsage >= 50 && SystemStats.memUsage < 80) return Config.colors.warning
        if(SystemStats.memUsage >= 80) return Config.colors.error
        return Config.colors.success
      }
    }
  
    BarText {
      text:SystemStats.memUsage + "%"
      color: Config.colors.fg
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
