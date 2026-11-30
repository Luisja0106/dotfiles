import Quickshell
import Quickshell.Io
import QtQuick

import "../../config/config.js" as Config

Rectangle {
  id: root

  property int memUsage: 0

  color: Config.colors.dark_8
  implicitHeight: memRow.implicitHeight + 6
  implicitWidth: memRow.implicitWidth + 12
  radius: height / 2

  Process {
    id: memProcess
    command: ["sh", "-c", "free | grep Mem"]

    stdout: SplitParser {
      onRead: data => {
        var p = data.trim().split(/\s+/)
        var total = parseInt(p[1]) || 1
        var used = parseInt(p[2]) || 0

        memUsage = Math.round(100 * used / total)
      }
    }
    Component.onCompleted: running = true
  }

  Timer {
    interval: 2000
    running: true
    repeat: true
    onTriggered: memProcess.running = true
  }

  Row {
    id: memRow
    anchors.centerIn: parent
    spacing: 4

    Text {
      text:"RAM"
      color: {
        if(memUsage >= 50 && memUsage < 80) return Config.colors.warning
        if(memUsage >= 80) return Config.colors.error
        return Config.colors.success
      }
      font {
        pixelSize: Config.bar.fontSize
        family: Config.bar.fontFamily
        bold: true
      }
    }
  
    Text {
      text:memUsage + "%"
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
      Quickshell.execDetached(["ghostty", "--title=htop", "-e", "htop"])
    }
  }
}
