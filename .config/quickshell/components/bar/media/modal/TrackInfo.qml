import QtQuick
import QtQuick.Layouts
import qs.services

import "../../../../config/config.js" as Config

ColumnLayout {
  id: root
  spacing: 3

  Text {
    Layout.fillWidth: true
    text: Media.title
    color: Theme.white
    font.family: Config.bar.fontFamily
    font.pixelSize: 18
    font.bold: true
    elide: Text.ElideRight
    maximumLineCount: 1
  }

  Text {
    Layout.fillWidth: true
    text: Media.album ? `${Media.artist} · ${Media.album}` : Media.artist
    color: Theme.highlight
    font.family: Config.bar.fontFamily
    font.pixelSize: 12
    elide: Text.ElideRight
    maximumLineCount: 1
  }
}
