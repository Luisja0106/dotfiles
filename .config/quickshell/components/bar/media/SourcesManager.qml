import QtQuick
import qs.services


Row {
  id: sourceDots
  spacing: 5
  visible: Media.playerCount > 1

  readonly property int maxDots: 3
  readonly property int dotCount: Math.min(Media.playerCount, maxDots)
  readonly property int maxStart: Math.max(0, Media.playerCount - maxDots)
  readonly property int start: Math.max(0, Math.min(Media.currentPlayerIndex - 1, maxStart))

  Repeater {
    model: sourceDots.dotCount

    delegate: SourceDot {
      required property int index
      player: Media.players[sourceDots.start + index] ?? null
    }
  }
}
