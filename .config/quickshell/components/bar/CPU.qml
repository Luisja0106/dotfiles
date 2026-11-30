import Quickshell
import Quickshell.Io
import QtQuick

import "../../config/config.js" as Config

Rectangle {
  id: root

  property int cpuUsage: 0
  property var lastCpuIdle: 0
  property var lastCpuTotal: 0

  color: Config.colors.dark_8
  implicitHeight: cpuRow.implicitHeight + 6
  implicitWidth: cpuRow.implicitWidth + 12
  radius: height / 2


  Process {
    id: cpuProcess
    command: ["sh", "-c", "head -1 /proc/stat"]

    stdout: SplitParser {
      onRead: data => {
        var p = data.trim().split(/\s+/)
        var idle = parseInt(p[4]) + parseInt(p[5])
        var total = p.slice(1,8).reduce((a,b) => a + parseInt(b), 0)

        if(lastCpuTotal > 0) {
          cpuUsage = Math.round(100 * (1 - (idle - lastCpuIdle) / (total - lastCpuTotal)))
        }

        lastCpuTotal = total
        lastCpuIdle = idle
      }
    }
    Component.onCompleted: running = true
  }

  Timer {
    interval: 2000
    running: true
    repeat: true
    onTriggered: cpuProcess.running = true
  }

  Row {
    id: cpuRow
    anchors.centerIn: parent
    spacing: 4

    Text {
      text:"CPU"
      color: {
        if(cpuUsage >= 50 && cpuUsage < 80) return Config.colors.warning
        if(cpuUsage >= 80) return Config.colors.error
        return Config.colors.success
      }
      font {
        pixelSize: Config.bar.fontSize
        family: Config.bar.fontFamily
        bold: true
      }
    }
  
    Text {
      text:cpuUsage + "%"
      color: Config.colors.fg
      font {
        pixelSize: Config.bar.fontSize
        family: Config.bar.fontFamily
        bold: true
      }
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
