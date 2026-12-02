import Quickshell
import QtQuick
import qs.components.bar.utils
import qs.services

import "../../../config/config.js" as Config

Rectangle {
  id: media
  implicitWidth: mediaRow.implicitWidth + 20
  implicitHeight: Config.bar.pillHeight
  radius: height / 2
  color: Theme.dark_8

  Row {
    id: mediaRow
    anchors.centerIn: parent
    spacing: 8

    BarText {
      text: ""
      color: Theme.accent
    }

    BarText {
      text: Media.title
      color: Theme.fg
      width: 100
      elide: Text.ElideRight
    }

    BarText {
      text: `󰍴 ${Media.artist}`
      color: Theme.fg
      width: 100
      elide: Text.ElideRight
    }

    BarText {
      text: Media.isPlaying ? "" : ""
      color: Theme.success
    }
  }

  MouseArea {
    anchors.fill: parent
    hoverEnabled: true
    acceptedButtons: Qt.LeftButton | Qt.RightButton
    cursorShape: Qt.PointingHandCursor

    onClicked: event => {
      if(event.button === Qt.LeftButton) {
        Media.togglePlay()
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

      if (accumulated > 0) {
        Media.cycle("next")
      } else {
        Media.cycle("previous")
      }
      accumulated = 0
    }
  }
}
