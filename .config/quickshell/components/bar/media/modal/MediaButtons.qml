import QtQuick
import Quickshell.Services.Mpris
import qs.components.utils
import qs.services

import "../../../../config/config.js" as Config

Item {
  id: root

  readonly property string volumeIcon: {
    if (!Media.canVolume) return "\uE45C"
    if (Media.volume <= 0.001) return "\uE45C"
    if (Media.volume < 0.5) return "\uE44C"
    return "\uE44A"
  }

  implicitHeight: controls.height

  component ControlButton: Item {
    id: button

    property string icon: ""
    property int iconSize: 20
    property bool active: false

    signal activated()

    implicitWidth: 34
    implicitHeight: 34
    opacity: enabled ? 1 : 0.28

    Behavior on opacity {
      NumberAnimation { duration: 120 }
    }

    PhosphorIcon {
      anchors.centerIn: parent
      icon: button.icon
      size: button.iconSize
      color: button.active ? Theme.accent : Theme.fg
    }

    MouseArea {
      anchors.fill: parent
      enabled: button.enabled
      cursorShape: Qt.PointingHandCursor
      onClicked: button.activated()
    }
  }

  Row {
    id: controls
    anchors.horizontalCenter: parent.horizontalCenter
    spacing: 14

    ControlButton {
      anchors.verticalCenter: parent.verticalCenter
      icon: "\uE422"
      active: Media.isShuffling
      enabled: Media.canShuffle
      onActivated: Media.toggleShuffle()
    }

    ControlButton {
      anchors.verticalCenter: parent.verticalCenter
      icon: "\uE5A4"
      enabled: Media.canGoPrevious
      onActivated: Media.previous()
    }

    Rectangle {
      id: playButton
      anchors.verticalCenter: parent.verticalCenter

      width: 54
      height: 54
      radius: width / 2
      color: playMouse.containsMouse ? Qt.lighter(Theme.accent, 1.12) : Theme.accent

      Behavior on color {
        ColorAnimation { duration: 120 }
      }

      PhosphorIcon {
        anchors.centerIn: parent
        icon: Media.isPlaying ? "\uE39E" : "\uE3D0"
        size: 26
        color: Theme.dark_9
      }

      MouseArea {
        id: playMouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: Media.togglePlay()
      }
    }

    ControlButton {
      anchors.verticalCenter: parent.verticalCenter
      icon: "\uE5A6"
      enabled: Media.canGoNext
      onActivated: Media.next()
    }

    ControlButton {
      anchors.verticalCenter: parent.verticalCenter
      icon: Media.loopStatus === MprisLoopState.Track ? "\uE3F8" : "\uE3F6"
      active: Media.loopStatus !== MprisLoopState.None
      enabled: Media.canLoop
      onActivated: Media.toggleLoop()
    }

    Item {
      id: volumeSlot

      property bool expanded: false

      anchors.verticalCenter: parent.verticalCenter
      implicitWidth: 34
      implicitHeight: 34

      ControlButton {
        anchors.fill: parent
        icon: root.volumeIcon
        active: volumeSlot.expanded
        enabled: Media.canVolume
        onActivated: volumeSlot.expanded = !volumeSlot.expanded
      }

      Rectangle {
        id: volumePanel

        property bool dragging: false
        property real dragVolume: Math.max(0, Math.min(1, Media.volume))

        readonly property real shownVolume: dragging
          ? dragVolume
          : Math.max(0, Math.min(1, Media.volume))

        visible: volumeSlot.expanded
        z: 100
        width: 46
        height: 164
        radius: 12
        color: Theme.dark_8
        border.width: 1
        border.color: Theme.dark_5

        anchors {
          horizontalCenter: parent.horizontalCenter
          bottom: parent.top
          bottomMargin: 10
        }

        Text {
          anchors {
            top: parent.top
            topMargin: 9
            horizontalCenter: parent.horizontalCenter
          }
          text: Math.round(volumePanel.shownVolume * 100) + "%"
          color: Theme.highlight
          font.family: Config.bar.fontFamily
          font.pixelSize: 10
        }

        Item {
          id: track

          width: 6
          height: parent.height - 52

          anchors {
            bottom: parent.bottom
            bottomMargin: 12
            horizontalCenter: parent.horizontalCenter
          }

          Rectangle {
            anchors.fill: parent
            radius: width / 2
            color: Theme.dark_5
          }

          Rectangle {
            anchors {
              left: parent.left
              right: parent.right
              bottom: parent.bottom
            }
            height: parent.height * volumePanel.shownVolume
            radius: width / 2
            color: Theme.accent
          }

          Rectangle {
            width: 12
            height: 12
            radius: width / 2
            color: Theme.white
            x: (track.width - width) / 2
            y: track.height * (1 - volumePanel.shownVolume) - height / 2
          }

          MouseArea {
            id: volumeArea

            anchors.fill: parent
            anchors.margins: -10
            cursorShape: Qt.SizeVerCursor

            property int lastPercent: -1

            function ratioAt(y) {
              return Math.max(0, Math.min(1, 1 - y / height))
            }

            function applyAt(y) {
              const ratio = ratioAt(y)
              volumePanel.dragVolume = ratio

              const percent = Math.round(ratio * 100)
              if (percent === lastPercent) return
              lastPercent = percent
              Media.setVolume(percent / 100)
            }

            onPressed: mouse => {
              lastPercent = -1
              volumePanel.dragging = true
              applyAt(mouse.y)
            }

            onPositionChanged: mouse => {
              if (volumePanel.dragging) applyAt(mouse.y)
            }

            onReleased: volumePanel.dragging = false
            onCanceled: volumePanel.dragging = false
          }
        }
      }
    }
  }
}
