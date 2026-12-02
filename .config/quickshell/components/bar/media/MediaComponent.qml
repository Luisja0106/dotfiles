import Quickshell
import QtQuick
import qs.components.bar.utils
import qs.services

import "../../../config/config.js" as Config

Rectangle {
  id: media
  implicitWidth: mediaText.implicitWidth + 12
  implicitHeight: Config.bar.pillHeight
  radius: height / 2
  color: Theme.dark_8

  BarText {
    id: mediaText
    anchors.centerIn: parent
    text: "Prueba"
    color: Theme.fg
  }

  MouseArea {
    id: mouse
    anchors.fill: parent
    cursorShape: Qt.PointingHandCursor
    acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton

    onClicked: event => {

      if(event.button === Qt.RightButton) {
        Media.players.forEach(player => {
          console.log(`services ${player.identity} ${player.dbusName} ${player.isPlaying} ${player.trackAlbum} ${player.trackAlbumArtist} ${player.desktopEntry} `)
        })

        console.log(`selectedName: ${Media.currentPlayer?.identity}`)
        return
      }

      if(event.button === Qt.MiddleButton) {
        Media.cycle("next")
        return
      }

      Media.togglePlay()
    }
  }
}
