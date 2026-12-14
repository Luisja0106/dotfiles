import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Mpris
import qs.services

import "../../../../config/config.js" as Config

Item {
  id: root

  property bool dragging: false
  property real dragRatio: 0

  readonly property MprisPlayer player: Media.currentPlayer
  readonly property bool canShow: {
    if (!player) return false
    if (!player.positionSupported) return false
    if (!player.lengthSupported) return false
    if (player.length <= 0) return false
    return true
  }
  readonly property real effectivePosition: canShow ? Media.trackPosition(player) : 0
  readonly property real liveRatio: canShow ? clamp(effectivePosition / player.length) : 0
  readonly property real shownRatio: dragging ? dragRatio : liveRatio
  readonly property int dotCount: 40

  readonly property real elapsed: {
    if (!player) return 0
    if (dragging) return dragRatio * player.length
    return effectivePosition
  }

  implicitHeight: content.implicitHeight
  visible: canShow

  function clamp(value) {
    return Math.max(0, Math.min(1, value))
  }

  function formatTime(seconds) {
    if (!isFinite(seconds) || seconds < 0) seconds = 0
    const total = Math.floor(seconds)
    const minutes = Math.floor(total / 60)
    const rest = total % 60
    return `${minutes}:${rest.toString().padStart(2, "0")}`
  }

  Timer {
    interval: 500
    repeat: true
    running: root.canShow && root.visible && (root.player?.isPlaying ?? false)
    onTriggered: root.player?.positionChanged()
  }

  Connections {
    target: root.player

    function onIsPlayingChanged() {
      if (root.player) root.player.positionChanged()
    }

  }

  Connections {
    target: root.player
    function onPostTrackChanged() {
      if (root.player) root.player.positionChanged()
    }
  }


  Column {
    id: content
    width: root.width
    spacing: 6

    Item {
      id: track
      width: parent.width
      height: 18

      Row {
        id: dots
        anchors.verticalCenter: parent.verticalCenter
        width: parent.width
        spacing: 2

        readonly property real dotWidth: (width - spacing * (root.dotCount - 1)) / root.dotCount

        Repeater {
          model: root.dotCount

          delegate: Rectangle {
            required property int index

            width: dots.dotWidth
            height: 4
            radius: 2
            color: (index + 0.5) / root.dotCount <= root.shownRatio ? Theme.accent : Theme.dark_5

            Behavior on color {
              ColorAnimation { duration: 80 }
            }
          }
        }
      }

      MouseArea {
        id: scrubArea
        anchors.fill: parent
        anchors.topMargin: -6
        anchors.bottomMargin: -6
        cursorShape: Qt.PointingHandCursor

        function ratioAt(x) {
          return root.clamp(x / Math.max(1, width))
        }

        onPressed: mouse => {
          root.dragging = true
          root.dragRatio = ratioAt(mouse.x)
        }

        onPositionChanged: mouse => {
          if (root.dragging) root.dragRatio = ratioAt(mouse.x)
        }

        onReleased: mouse => {
          if (!root.dragging) return
          const target = ratioAt(mouse.x)
          root.dragging = false
          Media.setPosition(target)
        }

        onCanceled: root.dragging = false
      }
    }

    RowLayout {
      width: parent.width

      Text {
        text: root.formatTime(root.elapsed)
        color: Theme.highlight
        font.family: Config.bar.fontFamily
        font.pixelSize: 10
      }

      Item {
        Layout.fillWidth: true
      }

      Text {
        text: root.formatTime(root.player ? root.player.length : 0)
        color: Theme.highlight
        font.family: Config.bar.fontFamily
        font.pixelSize: 10
      }
    }
  }
}
