pragma Singleton

import Quickshell
import Quickshell.Services.Mpris
import QtQuick

Singleton {
  id: root

  property string selectedName: ""
  readonly property var players: Mpris.players.values
  readonly property bool hasPlayers: players.length > 0

  readonly property MprisPlayer currentPlayer: {
    if(!hasPlayers) return null

    if (root.selectedName.trim()) {
     const selectedPlayer = players.find(player => player.dbusName === root.selectedName)
     if(selectedPlayer) return players.find(player => player.dbusName === root.selectedName)
    }

    return players.find(player => player.isPlaying) || players[0]
  }

  readonly property bool isPlaying: currentPlayer?.isPlaying ?? false
  readonly property string title: currentPlayer?.trackTitle || "Unknow Title"
  readonly property string artist: currentPlayer?.trackArtist || "Unknow Artist"
  readonly property string album: currentPlayer?.trackAlbum ?? ""
  readonly property string sourceName: currentPlayer?.identity ?? ""


  function togglePlay() {
    if(!currentPlayer) return

    if(currentPlayer.canTogglePlaying){
      currentPlayer.togglePlaying()
      return
    }

    if(!currentPlayer.isPlaying) {
      currentPlayer.play()
    } else {
      currentPlayer.pause()
    }
  }

  function previous() {
    if(!currentPlayer) return

    if(currentPlayer.canGoPrevious) {
      currentPlayer.previous()
    }
  }

  function next() {
    if(!currentPlayer) return

    if(currentPlayer.canGoNext) {
      currentPlayer.next()
    }
  }

  function cycle(state){
    if(!currentPlayer) return
    if(players.length <= 1) return
    
    if(state === "next") {
      const currentIndex = players.indexOf(currentPlayer)
      const nextIndex = (currentIndex + 1) % players.length
      root.selectedName = players[nextIndex].dbusName
    } else if(state === "previous") {
      const currentIndex = players.indexOf(currentPlayer)
      const previousIndex = (currentIndex - 1 + players.length) % players.length
      root.selectedName = players[previousIndex].dbusName
    }
  }
}
