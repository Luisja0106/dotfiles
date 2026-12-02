import Quickshell
import QtQuick
import qs.services

Item {
  id: tooltipRoot

  required property Item target
  property bool shown: false
  property string text: ""
  property int delay: 250
  property Component contentComponent: null

  property bool active: false

  width: 0
  height: 0

  onShownChanged: {
    if (shown) {
      if (delay <= 0) {
        active = true
      } else {
        delayTimer.restart()
      }
    } else {
      delayTimer.stop()
      active = false
    }
  }

  Timer {
    id: delayTimer
    interval: tooltipRoot.delay
    repeat: false
    onTriggered: {
      if (tooltipRoot.shown) {
        tooltipRoot.active = true
      }
    }
  }

  Component {
    id: defaultContent

    BarText {
      text: tooltipRoot.text
      color: Theme.fg
    }
  }

  Loader {
    active: tooltipRoot.active && (tooltipRoot.contentComponent !== null || tooltipRoot.text.length > 0)

    sourceComponent: PopupWindow {
      anchor.item: tooltipRoot.target
      anchor.edges: Edges.Bottom
      anchor.gravity: Edges.Bottom
      anchor.adjustment: PopupAdjustment.Slide

      implicitWidth: background.implicitWidth
      implicitHeight: background.implicitHeight + 8
      color: "transparent"
      visible: true

      Rectangle {
        id: background
        y: 8
        implicitWidth: contentLoader.implicitWidth + 16
        implicitHeight: contentLoader.implicitHeight + 10
        radius: 8
        color: Theme.dark_9
        border {
          width: 1
          color: Theme.accent
        }

        Loader {
          id: contentLoader
          anchors.centerIn: parent
          sourceComponent: tooltipRoot.contentComponent ?? defaultContent
        }
      }
    }
  }
}
