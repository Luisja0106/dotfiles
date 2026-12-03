pragma Singleton

import Quickshell
import Quickshell.Services.Mpris
import QtQuick

Singleton {
  id: root

  property string selectedName: ""

  readonly property var allPlayers: Mpris.players.values
  readonly property var players: allPlayers.filter(player => hasContent(player))
  readonly property int playerCount: players.length
  readonly property bool hasPlayers: playerCount > 0

  readonly property MprisPlayer currentPlayer: {
    if (!hasPlayers) return null

    if (selectedName) {
      const selectedPlayer = players.find(player => player.dbusName === selectedName)
      if (selectedPlayer) return selectedPlayer
    }

    return players.find(player => player.isPlaying) || players[0]
  }

  readonly property int currentPlayerIndex: players.indexOf(currentPlayer)

  readonly property bool isPlaying: currentPlayer?.isPlaying ?? false
  readonly property string title: currentPlayer?.trackTitle || "Unknown Title"
  readonly property string artist: currentPlayer?.trackArtist || "Unknown Artist"
  readonly property string album: currentPlayer?.trackAlbum ?? ""
  readonly property string sourceName: currentPlayer?.identity ?? ""

  function hasContent(player) {
    const isStopped = player.playbackState === MprisPlaybackState.Stopped
    return !isStopped || player.trackTitle !== ""
  }

  onPlayersChanged: {
    if (!selectedName) return

    const stillThere = players.some(player => player.dbusName === selectedName)
    if (!stillThere) selectedName = ""
  }

  function cycle(step) {
    if (players.length <= 1) return

    const currentIndex = players.indexOf(currentPlayer)
    const targetIndex = (currentIndex + step + players.length) % players.length
    selectedName = players[targetIndex].dbusName
  }

  function togglePlay() {
    if (!currentPlayer) return

    if (currentPlayer.canTogglePlaying) {
      currentPlayer.togglePlaying()
      return
    }

    if (currentPlayer.isPlaying && currentPlayer.canPause) {
      currentPlayer.pause()
      return
    }

    if (!currentPlayer.isPlaying && currentPlayer.canPlay) {
      currentPlayer.play()
    }
  }

  function previous() {
    if (currentPlayer?.canGoPrevious) currentPlayer.previous()
  }

  function next() {
    if (currentPlayer?.canGoNext) currentPlayer.next()
  }
}
