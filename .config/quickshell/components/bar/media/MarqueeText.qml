import Quickshell
import QtQuick
import qs.components.bar.utils
import qs.services

Item {
  id: marqueeText
  required property string text
  required property bool isPlaying
  property int speed: 30
  readonly property real maxTextWidth: 200
  readonly property bool isTextOverflowing: textItem.width > maxTextWidth

  width: isTextOverflowing ? maxTextWidth : textItem.width
  height: parent.height
  clip: true

  BarText {
    id: textItem
    text: marqueeText.text
    color: Theme.fg

    x: 0
    anchors.verticalCenter: parent.verticalCenter

    property real animationDuration: Math.max(1500, (textItem.implicitWidth - marqueeText.width) * marqueeText.speed)
    SequentialAnimation on x {
      running: marqueeText.isPlaying && marqueeText.isTextOverflowing
      loops: Animation.Infinite

      PauseAnimation { duration: 800 }

      NumberAnimation {
        to: marqueeText.width - textItem.width

        duration: textItem.animationDuration
      }

      PauseAnimation { duration: 1000 }

      NumberAnimation {
        to: 0 
        duration: textItem.animationDuration
      }

    }
  }
}
