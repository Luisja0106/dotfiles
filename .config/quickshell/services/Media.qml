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
  readonly property string artUrl: currentPlayer?.artUrl ?? ""
  readonly property real length: currentPlayer?.length ?? 0 
  readonly property real position: {
    const post = currentPlayer?.position ?? 0
    return post !== length ? post : -1
  }
  readonly property bool canSeek: currentPlayer?.canSeek ?? false
  readonly property bool canShuffle: {
    return (currentPlayer?.canShuffle && currentPlayer?.canControl) ?? false
  }
  readonly property bool isShuffling: currentPlayer?.shuffle ?? false
  readonly property bool canLoop : {
    return (currentPlayer?.loopSupported && currentPlayer?.canControl) ?? false
  }
  readonly property int loopStatus: currentPlayer?.loopStatus ?? MprisLoopState.None
  readonly property bool canChangePosition: {
    return (canSeek && currentPlayer?.positionSupported) ?? false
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
    if (currentPlayer?.canGoPrevious) currentPlayer.previous()
  }

  function next() {
    if (currentPlayer?.canGoNext) currentPlayer.next()
  }

  function seek(offset) {
    if (canSeek) currentPlayer.seek(offset)
  }

  function setPosition(ratio) {
    if (canChangePosition) currentPlayer.position = ratio * currentPlayer.length
  }

  function setSource(name) {
    const targetPlayer = players.find(player => player.dbusName === name)
    if (targetPlayer) selectedName = name
  }

  function toggleShuffle() {
    if (canShuffle) currentPlayer.shuffle = !currentPlayer.shuffle
  }

  function toggleLop() {
    if(!canLoop) return

    if(loopStatus === MprisLoopState.None) {
      currentPlayer.loopStatus = MprisLoopState.Playlist
    } else if(loopStatus === MprisLoopState.Track) {
      currentPlayer.loopStatus = MprisLoopState.Track
    } else {
      currentPlayer.loopStatus = MprisLoopState.None
    }
  }

}
