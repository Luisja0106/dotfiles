import QtQuick
import QtQuick.Layouts
import qs.components.utils
import qs.services

import "../../../../config/config.js" as Config

Item {
  id: root

  property bool expanded: false

  readonly property int count: Media.playerCount
  readonly property bool canExpand: count > 1

  implicitHeight: column.implicitHeight

  function collapse() {
    expanded = false
  }

  Connections {
    target: Media

    function onPlayersChanged() {
      if (!root.canExpand) root.collapse()
    }
  }

  Column {
    id: column
    width: root.width
    spacing: 4

    Rectangle {
      id: header
      width: parent.width
      height: 32
      radius: 16
      color: canExpand && headerMouse.containsMouse ? Theme.dark_7 : "transparent"

      Behavior on color {
        ColorAnimation { duration: 120 }
      }

      RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 10
        anchors.rightMargin: 10
        spacing: 8

        PhosphorIcon {
          icon: "\uE44A"
          size: 16
          color: Theme.accent
          Layout.alignment: Qt.AlignVCenter
        }

        Text {
          Layout.fillWidth: true
          text: Media.sourceName || "No source"
          color: Theme.white
          font.family: Config.bar.fontFamily
          font.pixelSize: 13
          font.bold: true
          elide: Text.ElideRight
          maximumLineCount: 1
        }

        Text {
          visible: root.canExpand
          text: root.count + (root.count === 1 ? " player" : " players")
          color: Theme.highlight
          font.family: Config.bar.fontFamily
          font.pixelSize: 11
          Layout.alignment: Qt.AlignVCenter
        }

        PhosphorIcon {
          visible: root.canExpand
          icon: root.expanded ? "\uE13C" : "\uE136"
          size: 14
          color: Theme.highlight
          Layout.alignment: Qt.AlignVCenter
        }
      }

      MouseArea {
        id: headerMouse
        anchors.fill: parent
        hoverEnabled: true
        enabled: root.canExpand
        cursorShape: root.canExpand ? Qt.PointingHandCursor : Qt.ArrowCursor
        onClicked: root.expanded = !root.expanded
      }
    }

    Column {
      id: list
      width: parent.width
      spacing: 2
      visible: root.expanded

      Repeater {
        model: Media.players

        delegate: Rectangle {
          required property var modelData

          width: list.width
          height: 32
          radius: 10
          color: {
            if (modelData === Media.currentPlayer) return Theme.dark_8
            if (rowMouse.containsMouse) return Theme.dark_7
            return "transparent"
          }

          Behavior on color {
            ColorAnimation { duration: 120 }
          }

          RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 10
            anchors.rightMargin: 10
            spacing: 8

            Rectangle {
              width: 6
              height: 6
              radius: 3
              color: modelData.isPlaying ? Theme.success
                                         : (modelData === Media.currentPlayer ? Theme.accent : Theme.muted)
              Layout.alignment: Qt.AlignVCenter
            }

            Text {
              Layout.fillWidth: true
              text: modelData.identity || modelData.dbusName
              color: Theme.fg
              font.family: Config.bar.fontFamily
              font.pixelSize: 12
              elide: Text.ElideRight
              maximumLineCount: 1
            }

            PhosphorIcon {
              visible: modelData === Media.currentPlayer
              icon: "\uE182"
              size: 14
              color: Theme.accent
              Layout.alignment: Qt.AlignVCenter
            }
          }

          MouseArea {
            id: rowMouse
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor

            onClicked: {
              Media.setSource(modelData.dbusName)
              root.collapse()
            }
          }
        }
      }
    }
  }
}
