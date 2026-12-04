import QtQuick
import Quickshell.Services.Mpris
import qs.services

Item {
  id: progressBar
  readonly property MprisPlayer player: Media.currentPlayer
  visible: canShow
  height: 3

  readonly property bool canShow: {
    if(player == null) return false
    if(!player.positionSupported) return false
    if(!player.lengthSupported) return false
    if(player.length <= 0) return false
    return true
  }
  readonly property real ratio: canShow ? Math.max(0, Math.min((player.position / player.length), 1)) : 0

  Timer {
    id: updateTimer
    interval: 500
    running: visible && player.isPlaying
    repeat: true
    triggeredOnStart: true

    onTriggered: player.positionChanged()
  }

  Connections {
    target: progressBar.player

    function onIsPlayingChanged() {
      if(!player.isPlaying) player.positionChanged()
    }
  }

  Rectangle {
    id: bar

    color: Theme.highlight
    radius: height / 2

    height: parent.height
    width: parent.width * ratio
  }
}
