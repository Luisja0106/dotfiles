pragma Singleton

import Quickshell
import Quickshell.Services.Mpris
import QtQuick
import Quickshell.Io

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
  readonly property string artUrl: currentPlayer?.trackArtUrl ?? ""
  readonly property real length: currentPlayer?.length ?? 0 
  readonly property bool canSeek: currentPlayer?.canSeek ?? false
  readonly property bool canShuffle: {
    return (currentPlayer?.shuffleSupported && currentPlayer?.canControl) ?? false
  }
  readonly property bool isShuffling: currentPlayer?.shuffle ?? false
  readonly property bool canLoop : {
    return (currentPlayer?.loopSupported && currentPlayer?.canControl) ?? false
  }
  readonly property int loopStatus: currentPlayer?.loopState ?? MprisLoopState.None
  readonly property bool canChangePosition: {
    return (canSeek && currentPlayer?.positionSupported) ?? false
  }
  readonly property bool canGoPrevious: currentPlayer?.canGoPrevious ?? false
  readonly property bool canGoNext: currentPlayer?.canGoNext ?? false
  readonly property bool canVolume: {
    return (currentPlayer?.volumeSupported && currentPlayer?.canControl) ?? false
  }
  readonly property real volume: {
    return Math.max(0, Math.min(1, currentPlayer?.volume ?? 1))
  }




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
    if (canGoPrevious) currentPlayer.previous()
  }

  function next() {
    if (canGoNext) currentPlayer.next()
  }

  function seek(offset) {
    if (canSeek) currentPlayer.seek(offset)
  }

  function setPosition(ratio) {
    if (!canChangePosition) return
    if (currentPlayer.length <= 0) return

    const clamped = Math.max(0, Math.min(1, ratio))
    currentPlayer.position = clamped * currentPlayer.length
  }

  function trackPosition(player) {
    if (!player) return 0

    const total = player.length
    const current = player.position
    if (!(total > 0)) return Math.max(0, current)

    if (player.loopState === MprisLoopState.Track && current > total) {
      return current % total
    }

    return Math.max(0, Math.min(current, total))
  }

  function setSource(name) {
    const targetPlayer = players.find(player => player.dbusName === name)
    if (targetPlayer) selectedName = name
  }

  function setVolume(value) {
    if (!canVolume) return

    const clamped = Math.max(0, Math.min(1, value))
    currentPlayer.volume = clamped
  }

  function toggleShuffle() {
    if (canShuffle) currentPlayer.shuffle = !currentPlayer.shuffle
  }

  function toggleLoop() {
    if(!canLoop) return

    if(loopStatus === MprisLoopState.None) {
      currentPlayer.loopState = MprisLoopState.Playlist
    } else if(loopStatus === MprisLoopState.Playlist) {
      currentPlayer.loopState = MprisLoopState.Track
    } else {
      currentPlayer.loopState = MprisLoopState.None
    }
  }

  IpcHandler {
    target: "Media"

    function togglePlay() {
      root.togglePlay()
    }

    function previous() {
      root.previous()
    }

    function next() {
      root.next()
    }

    function nextSource() {
      root.cycle(1)
    }
  }

}
