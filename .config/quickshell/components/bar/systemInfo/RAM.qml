import Quickshell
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
    id: mouse
    anchors.fill: parent
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    onClicked: {
      Quickshell.execDetached(["ghostty", "--title=htop", "-e", "nvtop"])
    }
  }

  Tooltip {
    target: root
    shown: mouse.containsMouse
    text: mouse.containsMouse
      ? `${SystemStats.memUsedGb.toFixed(1)}G/${SystemStats.memTotalGb.toFixed(1)}G used`
      : ""
  }
}
