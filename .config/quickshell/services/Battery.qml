pragma Singleton

import Quickshell
import Quickshell.Services.UPower
import QtQuick

Singleton {
  id: root

  readonly property UPowerDevice battery: UPower.displayDevice

  readonly property real percentage: battery?.percentage ?? 0
  readonly property bool charging: !UPower.onBattery
}
