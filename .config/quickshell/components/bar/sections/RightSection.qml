import Quickshell
import QtQuick
import qs.components.bar.systemInfo
import qs.components.bar.volume

Row {
  spacing: 6
  
  VolumeManager {}
  SystemInfo {}
}
