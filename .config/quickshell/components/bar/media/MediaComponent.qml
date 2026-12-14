import QtQuick
import qs.components.bar.utils
import qs.components.bar.media.modal
import qs.components.utils
import qs.services

import "../../../config/config.js" as Config

Rectangle {
  id: media

  property bool modalOpen: false
  implicitWidth: mediaRow.implicitWidth + 20
  implicitHeight: Config.bar.pillHeight
  radius: height / 2
  color: Theme.dark_8
  visible: Media.hasPlayers

  Row {
    id: mediaRow
    anchors.centerIn: parent
    spacing: 10

    SoundWave {
      isPlaying: Media.isPlaying
    }

    MarqueeText {
      anchors.verticalCenter: parent.verticalCenter
      text: `${Media.title} 󰍴 ${Media.artist}`
      isPlaying: Media.isPlaying
      maxWidth: 200
    }

    SourcesManager {
      anchors.verticalCenter: parent.verticalCenter
    }

    PhosphorIcon {
      icon: Media.isPlaying ? "\uE39E" : "\uE3D0"
      color: Theme.success
    }
  }

  ProgressBar {
    anchors {
      left: parent.left
      right: parent.right
      bottom: parent.bottom
      
      margins: {
        left: 5
        right: 5
        bottom: 1
      }
    }
  }

  Loader {
    id: modalLoader
    active: modalOpen
    sourceComponent: MediaModal {
      target: media
      isOpen: modalOpen
    }
  }

  Connections {
    target: modalLoader.item

    function onCloseRequested() {
      modalOpen = false
    }
  }

  Connections {
    target: Media

    function onHasPlayersChanged() {
      if(!Media.hasPlayers) modalOpen = false
    }
  }
  MouseArea {
    id: mouse
    anchors.fill: parent
    hoverEnabled: true
    acceptedButtons: Qt.LeftButton | Qt.RightButton
    cursorShape: Qt.PointingHandCursor

    onClicked: event => {
      if(event.button === Qt.LeftButton) Media.togglePlay()
      if(event.button === Qt.RightButton) {
        modalOpen = !modalOpen
      }
    }
  }

  Tooltip {
    target: media
    shown: mouse.containsMouse
    text: mouse.containsMouse
      ? `Source: ${Media.sourceName} (${Media.currentPlayerIndex + 1}/${Media.playerCount})`
      : ""
  }

  WheelHandler {
    property int accumulated: 0
    acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad

    onWheel: event => {
      accumulated += event.angleDelta.y
      if (Math.abs(accumulated) < 120) return

      Media.cycle(accumulated > 0 ? 1 : -1)
      accumulated = 0
    }
  }
}
