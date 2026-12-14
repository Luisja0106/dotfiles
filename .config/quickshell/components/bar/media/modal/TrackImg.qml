import QtQuick
import qs.components.utils
import qs.services

import "../../../../config/config.js" as Config

Item {
  id: root

  implicitWidth: 240
  implicitHeight: 240

  Rectangle {
    anchors.fill: parent
    radius: 16
    color: Theme.dark_8
    clip: true

    Image {
      id: art
      anchors.fill: parent
      source: Media.artUrl
      // Card is 240px wide at 1x scale; decoding at 480 wasted 4x the pixels.
      // Bump to 480 if the display is ever used at 2x scale.
      sourceSize.width: 240
      sourceSize.height: 240
      fillMode: Image.PreserveAspectCrop
      // Do not retain decoded covers across track changes (QQuickPixmapCache growth).
      cache: false
      asynchronous: true
      visible: status === Image.Ready
    }

    Column {
      anchors.centerIn: parent
      spacing: 8
      visible: !art.visible

      PhosphorIcon {
        icon: "\uE340"
        size: 44
        color: Theme.dark_5
        anchors.horizontalCenter: parent.horizontalCenter
      }

      Text {
        text: "No artwork"
        color: Theme.muted
        font.family: Config.bar.fontFamily
        font.pixelSize: 12
        anchors.horizontalCenter: parent.horizontalCenter
      }
    }

    Rectangle {
      anchors.fill: parent
      color: "#99000000"
      opacity: hoverArea.containsMouse ? 1 : 0
      visible: opacity > 0

      Behavior on opacity {
        NumberAnimation { duration: 150 }
      }

      PhosphorIcon {
        anchors.centerIn: parent
        icon: Media.isPlaying ? "\uE39E" : "\uE3D0"
        size: 40
        color: Theme.white
      }
    }

    MouseArea {
      id: hoverArea
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: Qt.PointingHandCursor
      onClicked: Media.togglePlay()
    }
  }
}
