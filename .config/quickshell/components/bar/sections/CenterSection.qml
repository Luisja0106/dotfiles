import Quickshell
import QtQuick
import qs.components.bar.submap
import qs.components.bar.clock


Item {
  implicitWidth: clock.implicitWidth
  implicitHeight: clock.implicitHeight

  Submap {
    anchors {
      right: clock.left
      rightMargin: 6
      verticalCenter: clock.verticalCenter
    }
  }

  Clock {
    id: clock
  }
}

