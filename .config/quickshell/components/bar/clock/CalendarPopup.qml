import Quickshell
import QtQuick
import QtQuick.Controls
import qs.components.bar.utils

import "../../../config/config.js" as Config

PopupWindow {
  id: calendarPopup

  required property Item target
  required property date currentDate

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
    color: Config.colors.dark_9
    border {
      width: 1
      color: Config.colors.accent
    }

    Column {
      id: content
      anchors.centerIn: parent
      spacing: 8

      BarText {
        anchors.horizontalCenter: parent.horizontalCenter
        text: grid.locale.toString(calendarPopup.currentDate, "MMMM yyyy")
      }

      DayOfWeekRow {
        width: grid.width
        locale: grid.locale

        delegate: BarText {
          required property string shortName
          text: shortName
          color: Config.colors.highlight
          horizontalAlignment: Text.AlignHCenter
        }
      }

      MonthGrid {
        id: grid
        width: 240
        height: 160
        locale: Qt.locale("en_US")
        month: calendarPopup.currentDate.getMonth()
        year: calendarPopup.currentDate.getFullYear()

        delegate: BarText {
          required property var model
          text: model.day
          color: model.today ? Config.colors.accent : Config.colors.fg
          opacity: model.month === grid.month ? 1 : 0.3
          horizontalAlignment: Text.AlignHCenter
          verticalAlignment: Text.AlignVCenter
        }
      }
    }
  }
}
