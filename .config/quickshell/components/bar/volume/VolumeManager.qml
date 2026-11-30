import Quickshell
import QtQuick
import qs.components.bar.utils
import qs.services

import "../../../config/config.js" as Config

Rectangle {
  id: root
  implicitHeight: parent.implicitHeight
  implicitWidth: volumeRow.implicitWidth + 12
  color: Config.colors.surface
  radius: height / 2
  Row {
    id: volumeRow
    anchors.centerIn: parent
    spacing: 6 

    BarText {
      text: {
        if(Audio.muted) return ""
        if(Audio.volume < 0.30) return ""
        return ""
      }
      color: Audio.muted ? Config.colors.urgent : Config.colors.highlight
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
