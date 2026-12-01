import Quickshell
import QtQuick
import qs.components.bar.utils
import qs.services

import "../../../config/config.js" as Config

Rectangle {
  id: root

  implicitHeight: Config.bar.pillHeight
  implicitWidth: batteryRow.implicitWidth + 12
  radius: height / 2
  color: Theme.dark_8

  readonly property real percentage: Math.round(Battery.percentage * 100)

  Row {
    id: batteryRow
    spacing: 4
    anchors.centerIn: parent



    BarText {
      text: {
        if(Battery.charging) return "󰂋"
        if(root.percentage <= 20) return "󰁺"
        if(root.percentage <= 50) return "󰁿"
        if(root.percentage <= 80) return "󰂁"
        return "󰁹"
      }

      color: {
        if(root.percentage <= 20) return Theme.error
        if(root.percentage <= 50) return Theme.warning
        return Theme.success
      }
    }

    BarText {
      text: root.percentage + "%"
      color: Theme.fg
    }
  }
}
