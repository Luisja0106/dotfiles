import Quickshell
import QtQuick
import qs.components.bar.utils
import qs.components.utils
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



    PhosphorIcon {
      icon: {
        if(Battery.charging) return "\uE0BC"
        if(root.percentage <= 20) return "\uE7BE"
        if(root.percentage <= 50) return "\uE7C0"
        if(root.percentage <= 80) return "\uE7C2"
        return "\uE7C4"
      }
      type: "fill"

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
