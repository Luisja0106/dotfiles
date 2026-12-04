import QtQuick
import qs.services


Rectangle {
  id: sourceDot

  required property var player
  readonly property bool isCurrentSource: player === Media.currentPlayer
  readonly property bool isPlaying: player?.isPlaying ?? false


  width: 5
  height: 5
  radius: height / 2

  color: {
    if(isCurrentSource) return Theme.accent
    if(isPlaying) return Theme.success
    return Theme.muted
  }


  Behavior on color { ColorAnimation { duration: 150 } }
}
