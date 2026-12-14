import Quickshell
import QtQuick
import qs.components.bar.systemInfo
import qs.components.bar.volume
import qs.components.bar.battery
import qs.components.bar.tray
import qs.components.bar.notifications

Row {
  spacing: 6


  Tray {}
  VolumeManager {}
  Battery {}
  SystemInfo {}
  NotificationButton {}
}
