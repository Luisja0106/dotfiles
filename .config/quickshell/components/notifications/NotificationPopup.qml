import QtQuick
import QtQuick.Layouts
import qs.services

import "../../config/config.js" as Config


Rectangle {
  id: card
  required property var modelData

  Layout.fillWidth: true
  Layout.preferredHeight: layout.implicitHeight + 20
  
  color: Theme.dark_8
  border.width: 2
  border.color: {
    if(Notifications.isCritical(modelData)) return Theme.urgent
    if(Notifications.isLow(modelData)) return Theme.muted
    return Theme.accent
  }

  RowLayout {
    id: layout

    anchors.fill: parent
    anchors.margins: 10
    spacing: 10

    Image {
      Layout.preferredWidth: 40
      Layout.preferredHeight: 40
      Layout.alignment: Qt.AlignTop
      fillMode: Image.PreserveAspectFit
      visible: source.toString() !== ""
      source: card.modelData.image || card.modelData.icon || ""
    }

    ColumnLayout {
      Layout.fillWidth: true
      spacing: 2

      Text {
        Layout.fillWidth: true
        font.pixelSize: 16
        font.bold: true
        font.family: Config.bar.fontFamily
        color: Theme.highlight
        elide: Text.ElideRight
        text: card.modelData.summary
      }

      Text {
        Layout.fillWidth: true
        visible: text !== ""
        font.pixelSize: 12
        font.family: Config.bar.fontFamily
        color: Theme.fg
        wrapMode: Text.WordWrap
        text: card.modelData.body
      }
    }
  }
  MouseArea {
    id: mouse
    anchors.fill: parent
    acceptedButtons: Qt.LeftButton | Qt.RightButton
    onClicked: event => {
      if(event.button === Qt.RightButton) Notifications.dismiss(card.modelData)
    }
  }

  Timer {
    running: !Notifications.isCritical(card.modelData)
    interval: 5000

    onTriggered: {
      Notifications.dismiss(card.modelData)
    }
  }
}
