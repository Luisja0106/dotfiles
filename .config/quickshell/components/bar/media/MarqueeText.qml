import QtQuick
import qs.components.bar.utils
import qs.services

Item {
  id: marquee

  required property string text
  required property bool isPlaying
  property real maxWidth: 200
  property real msPerPixel: 30

  property real progress: 0

  readonly property real fullWidth: label.implicitWidth
  readonly property real viewWidth: Math.min(fullWidth, maxWidth)
  readonly property real overflow: fullWidth - viewWidth
  readonly property real scrollDuration: Math.max(600, overflow * msPerPixel)

  implicitWidth: viewWidth
  implicitHeight: label.implicitHeight
  clip: true

  function refresh() {
    scroll.stop()
    marquee.progress = 0
    if (isPlaying && overflow > 0) scroll.start()
  }

  onTextChanged: refresh()
  onOverflowChanged: refresh()
  onIsPlayingChanged: refresh()
  Component.onCompleted: refresh()

  BarText {
    id: label
    text: marquee.text
    color: Theme.fg
    x: -marquee.overflow * marquee.progress
    anchors.verticalCenter: parent.verticalCenter
  }

  SequentialAnimation {
    id: scroll
    loops: Animation.Infinite

    PauseAnimation { duration: 800 }

    NumberAnimation {
      target: marquee
      property: "progress"
      from: 0
      to: 1
      duration: marquee.scrollDuration
    }

    PauseAnimation { duration: 1000 }

    NumberAnimation {
      target: marquee
      property: "progress"
      from: 1
      to: 0
      duration: marquee.scrollDuration
    }
  }
}
