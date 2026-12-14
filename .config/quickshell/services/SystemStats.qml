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
  property real memUsedGb: 0
  property real memTotalGb: 0

  function updateCpuUsage(content) {
    const firstEnd = content.indexOf("\n")
    const firstLine = firstEnd === -1 ? content : content.slice(0, firstEnd)
    const fields = firstLine.trim().split(/\s+/)
    const idle = Number(fields[4]) + Number(fields[5])
    let total = 0
    for (let i = 1; i < 9; i++) {
      total += Number(fields[i])
    }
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

  function readMemValue(line) {
    const fields = line.trim().split(/\s+/)
    return Number(fields[1]) || 0
  }

  function updateMemUsage(content) {
    const nl1 = content.indexOf("\n")
    const nl2 = nl1 === -1 ? -1 : content.indexOf("\n", nl1 + 1)
    const nl3 = nl2 === -1 ? -1 : content.indexOf("\n", nl2 + 1)
    if (nl1 === -1 || nl2 === -1) return

    const line0 = content.slice(0, nl1)
    const line2 = nl3 === -1 ? content.slice(nl2 + 1) : content.slice(nl2 + 1, nl3)
    const total = readMemValue(line0) // line 0: MemTotal
    const used = total - readMemValue(line2) // line 2: MemAvailable

    if (total > 0 && used >= 0) {
      memTotalGb = total / 1048576 //kb in gb
      memUsedGb = used / 1048576
      memUsage = Math.round(100 * used / total)
    }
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
