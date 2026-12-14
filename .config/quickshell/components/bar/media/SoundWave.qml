import QtQuick
import qs.services

Item {
  id: soundWave
  property bool isPlaying: false

  width: 20
  height: parent.height
  anchors.verticalCenter: parent.verticalCenter

  Row {
    id: waveRow
    anchors.centerIn: parent

    property int barNumber: 5
    property real barSpacing: 2
    property real barWidth: (soundWave.width - barSpacing * (barNumber - 1)) / barNumber
    property int minHeight: 4
    property int maxHeight: soundWave.height - 6

    spacing: waveRow.barSpacing

    Repeater {
      model: waveRow.barNumber
      delegate: Rectangle {
        id: bar
        required property int index
        readonly property real minScale: waveRow.minHeight / Math.max(1, waveRow.maxHeight)

        width: waveRow.barWidth
        height: waveRow.maxHeight
        anchors.verticalCenter: parent.verticalCenter
        color: Theme.accent
        radius: 2

        transform: Scale {
          origin.x: bar.width / 2
          origin.y: bar.height / 2
          yScale: bar.minScale

          SequentialAnimation on yScale {
            running: soundWave.isPlaying && soundWave.visible
            loops: Animation.Infinite
            alwaysRunToEnd: true

            NumberAnimation {
              to: 1.0
              duration: 200 + (bar.index * 120)
              easing.type: Easing.InOutSine
            }

            NumberAnimation {
              to: bar.minScale
              duration: (200 + (bar.index * 120)) * 0.8
              easing.type: Easing.InOutSine
            }
          }
        }
      }
    }
  }
}
