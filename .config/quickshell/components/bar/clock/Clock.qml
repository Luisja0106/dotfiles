import Quickshell
import QtQuick
import qs.components.bar.utils

import "../../../config/config.js" as Config

Rectangle {
  id: clock
  anchors.centerIn: parent
  implicitHeight: parent.implicitHeight
  implicitWidth: clockRow.implicitWidth + 12
  radius: height / 2
  color: Config.colors.dark_8

  SystemClock {
    id: systemClock
    precision: SystemClock.Minutes
  }

  Row {
    id: clockRow
    anchors.centerIn: parent
    spacing: 8

    BarText {
      text: ""
      color: Config.colors.highlight
    }

    BarText {
      text: Qt.formatDateTime(systemClock.date, "ddd, dd. MMM HH:mm")
      color: Config.colors.fg
    }
  }

  MouseArea {
    anchors.fill: parent
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
  }
}
