import Quickshell
import QtQuick
import qs.components.bar.utils
import qs.components.utils
import qs.services

import "../../../config/config.js" as Config

Rectangle {
  id: root
  implicitHeight: Config.bar.pillHeight
  implicitWidth: volumeRow.implicitWidth + 12
  color: Theme.surface
  radius: height / 2
  Row {
    id: volumeRow
    anchors.centerIn: parent
    spacing: 6 

    PhosphorIcon {
      icon: {
        if(Audio.muted) return "\uE45C"
        if(Audio.volume < 0.30) return "\uE44C"
        return "\uE44A"
      }
      type: "fill"
      color: Audio.muted ? Theme.urgent : Theme.highlight
    }

    BarText {
      text: Math.round(Audio.volume * 100) + "%"
    }

  }

  MouseArea {
    anchors.fill: parent
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    acceptedButtons: Qt.LeftButton | Qt.RightButton

      onClicked: (mouse) => {
        if(mouse.button === Qt.RightButton) {
          Audio.toggleMute()
          return
        }
        if(mouse.button === Qt.LeftButton) {
          Quickshell.execDetached(["pavucontrol"])
          return
        }
      }
  }

  WheelHandler {
    property int accumulated: 0
    acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
 
    onWheel: event => {
      accumulated += event.angleDelta.y
      if (Math.abs(accumulated) < 120) return
 
      Audio.setVolume(Audio.volume + (accumulated > 0 ? 0.01 : -0.01))
      accumulated = 0
    }
  }
}
