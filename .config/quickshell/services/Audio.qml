pragma Singleton

import Quickshell
import Quickshell.Services.Pipewire
import QtQuick

Singleton {
  id: root

  readonly property PwNode output: Pipewire.defaultAudioSink
  PwObjectTracker {
    objects: [root.output]
  }

  readonly property real volume: output?.audio?.volume ?? 0
  readonly property bool muted: output?.audio?.muted ?? false

  function setVolume(value) {
    if(!root.output) return
    root.output.audio.volume = value
  }

  function toggleMute() {
    if(!root.output) return
    root.output.audio.muted = !root.output.audio.muted
  }
}
