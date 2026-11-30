pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
  id: root

  property int cpuUsage: 0
  property real lastCpuIdle: 0
  property real lastCpuTotal: 0
  property int memUsage: 0

  function updateCpuUsage(content) {
    const fields = content.split("\n")[0].trim().split(/\s+/)
    const idle = Number(fields[4]) + Number(fields[5])
    const total = fields.slice(1,9).reduce((a,b) => a + Number(b), 0)
    const totalDiff = total - lastCpuTotal

    if (lastCpuTotal > 0 && totalDiff > 0) {
      cpuUsage = Math.round(100 * (1 - (idle - lastCpuIdle) / totalDiff))
    }

    lastCpuIdle = idle
    lastCpuTotal = total
  }

  FileView {
    id: statFileCpu
    path: "/proc/stat"
    onLoaded: root.updateCpuUsage(statFileCpu.text())
  }

  function getMemNum(line) {
    const fields = line.trim().split(/\s+/)
    return Number(fields[1]) || 0
  }

  function updateMemUsage(content) {
    const total = getMemNum(content.split("\n")[0])
    const used = (total - getMemNum(content.split("\n")[2]))

    memUsage = Math.round(100 * used / total)
  }

  FileView {
    id: statFileMem
    path: "/proc/meminfo"
    onLoaded: root.updateMemUsage(statFileMem.text())
  }

  Timer {
    interval: 2000
    running: true
    repeat: true
    onTriggered: {
      statFileCpu.reload()
      statFileMem.reload()
    }
  }
}
