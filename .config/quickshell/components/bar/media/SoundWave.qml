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
    property int maxHeight: soundWave.height - 4

    spacing: waveRow.barSpacing

    Repeater {
      model: waveRow.barNumber
      delegate: Rectangle {
        required property int index

        width: waveRow.barWidth
        height: waveRow.minHeight
        anchors.verticalCenter: parent.verticalCenter
        color: Theme.accent
        radius: 2

        SequentialAnimation on height {
          running: soundWave.isPlaying && soundWave.visible
          loops: Animation.Infinite
          alwaysRunToEnd: true

          NumberAnimation {
            to: waveRow.maxHeight
            duration: (200 + (index * 120))
            easing.type: Easing.InOutSine
          }

          NumberAnimation {
            to: waveRow.minHeight
            duration: (200 + (index * 120))*0.8
            easing.type: Easing.InOutSine
          }
        }
      }
    }
  }
}
