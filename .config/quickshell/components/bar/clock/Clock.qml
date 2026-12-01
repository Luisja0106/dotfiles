import Quickshell
import QtQuick
import qs.components.bar.utils

import "../../../config/config.js" as Config

Rectangle {
  id: clock
  implicitHeight: clockRow.implicitHeight + 12
  implicitWidth: clockRow.implicitWidth + 15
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
    id: mouse
    anchors.fill: parent
    hoverEnabled: true
  }

  CalendarPopup {
    target: clock
    currentDate: systemClock.date
    visible: mouse.containsMouse
  }
}
