import Quickshell
import QtQuick
import qs.components.bar.utils
import qs.services

Rectangle {
  id: clock
  implicitHeight: clockRow.implicitHeight + 12
  implicitWidth: clockRow.implicitWidth + 15
  radius: height / 2
  color: Theme.dark_8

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
      color: Theme.highlight
    }

    BarText {
      text: Qt.formatDateTime(systemClock.date, "ddd, dd. MMM HH:mm")
      color: Theme.fg
    }
  }

  MouseArea {
    id: mouse
    anchors.fill: parent
    hoverEnabled: true
  }

  Loader {
    active: mouse.containsMouse
    sourceComponent: CalendarPopup {
      target: clock
      currentDate: systemClock.date
      visible: true
    }
  }
}
