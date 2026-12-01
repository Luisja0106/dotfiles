import Quickshell
import QtQuick
import qs.components.bar.systemInfo
import qs.components.bar.volume
import qs.components.bar.battery

Row {
  spacing: 6
  
  VolumeManager {}
  Battery {}
  SystemInfo {}
}
