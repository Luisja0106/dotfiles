import Quickshell
import QtQuick
import qs.components.bar.utils
import qs.services

PopupWindow {
  id: calendarPopup

  required property Item target
  required property date currentDate
  readonly property var calendarLocale: Qt.locale("en_US")
  readonly property int displayYear: currentDate.getFullYear()
  readonly property int displayMonth: currentDate.getMonth()
  readonly property int todayDay: currentDate.getDate()
  readonly property int firstWeekday: new Date(displayYear, displayMonth, 1).getDay()

  anchor.item: target
  anchor.edges: Edges.Bottom
  anchor.gravity: Edges.Bottom

  implicitWidth: background.implicitWidth
  implicitHeight: background.implicitHeight + 8
  color: "transparent"

  Rectangle {
    id: background
    y: 8
    implicitWidth: content.implicitWidth + 24
    implicitHeight: content.implicitHeight + 24
    radius: 12
    color: Theme.dark_9
    border {
      width: 1
      color: Theme.accent
    }

    Column {
      id: content
      anchors.centerIn: parent
      spacing: 8

      BarText {
        anchors.horizontalCenter: parent.horizontalCenter
        text: calendarPopup.calendarLocale.toString(calendarPopup.currentDate, "MMMM yyyy")
      }

      Grid {
        width: 240
        columns: 7

        Repeater {
          model: 7

          delegate: BarText {
            required property int index
            width: 240 / 7
            text: calendarPopup.calendarLocale.dayName(index === 0 ? 7 : index, Locale.ShortFormat)
            color: Theme.highlight
            horizontalAlignment: Text.AlignHCenter
          }
        }
      }

      Grid {
        id: grid
        width: 240
        height: 160
        columns: 7

        Repeater {
          model: 42

          delegate: BarText {
            required property int index
            readonly property date cellDate: new Date(
              calendarPopup.displayYear,
              calendarPopup.displayMonth,
              1 - calendarPopup.firstWeekday + index
            )
            readonly property bool inMonth: cellDate.getMonth() === calendarPopup.displayMonth
            readonly property bool isToday: inMonth && cellDate.getDate() === calendarPopup.todayDay

            width: grid.width / 7
            height: grid.height / 6
            text: cellDate.getDate()
            color: isToday ? Theme.accent : Theme.fg
            opacity: inMonth ? 1 : 0.3
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
          }
        }
      }
    }
  }
}
