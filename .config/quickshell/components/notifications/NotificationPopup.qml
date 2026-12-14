import QtQuick
import QtQuick.Layouts
import Quickshell
import qs.services

import "../../config/config.js" as Config

Item {
  id: card
  required property var modelData
  required property int index

  readonly property var prev: index > 0 ? (Notifications.model?.values?.[index - 1] ?? null) : null
  readonly property bool firstOfApp: !prev || prev.appName !== card.modelData.appName

  readonly property bool hovered: hover.hovered
  readonly property bool critical: Notifications.isCritical(card.modelData)
  readonly property bool low: Notifications.isLow(card.modelData)
  readonly property var actions: card.modelData.actions || []

  width: ListView.view ? ListView.view.width : 400
  implicitHeight: content.implicitHeight
  height: implicitHeight

  HoverHandler { id: hover }

  ColumnLayout {
    id: content
    width: parent.width
    spacing: 6

    RowLayout {
      id: header
      visible: card.firstOfApp
      Layout.fillWidth: true
      spacing: 6

      Image {
        Layout.preferredWidth: 16
        Layout.preferredHeight: 16
        sourceSize.width: 16
        sourceSize.height: 16
        asynchronous: true
        fillMode: Image.PreserveAspectFit
        visible: source.toString() !== ""
        source: card.modelData.appIcon ? Quickshell.iconPath(card.modelData.appIcon, true) : ""
      }

      Text {
        Layout.fillWidth: true
        font.pixelSize: 11
        font.family: Config.bar.fontFamily
        color: Theme.fg
        elide: Text.ElideRight
        textFormat: Text.PlainText
        text: card.modelData.appName || "Notification"
      }
    }

    Rectangle {
      id: body
      Layout.fillWidth: true
      Layout.preferredHeight: bodyLayout.implicitHeight + 20
      color: Theme.dark_8
      border.width: 2
      border.color: card.critical ? Theme.urgent : card.low ? Theme.muted : Theme.accent

      // Click surface (behind the actions and close button).
      MouseArea {
        id: cardClick
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
        onClicked: event => {
          if (event.button === Qt.LeftButton) {
            for (const a of card.actions) {
              if (a.identifier === "default") { a.invoke(); return }
            }
          } else {
            Notifications.dismiss(card.modelData)
          }
        }
      }

      RowLayout {
        id: bodyLayout
        anchors.fill: parent
        anchors.margins: 10
        spacing: 10

        Image {
          Layout.preferredWidth: 40
          Layout.preferredHeight: 40
          Layout.alignment: Qt.AlignTop
          sourceSize.width: 40
          sourceSize.height: 40
          asynchronous: true
          cache: false
          fillMode: Image.PreserveAspectFit
          visible: source.toString() !== ""
          source: card.modelData.image || (card.modelData.appIcon ? Quickshell.iconPath(card.modelData.appIcon, true) : "")
        }

        ColumnLayout {
          Layout.fillWidth: true
          Layout.rightMargin: 14 // leave room for the close button
          spacing: 2

          Text {
            Layout.fillWidth: true
            font.pixelSize: 16
            font.bold: true
            font.family: Config.bar.fontFamily
            color: Theme.highlight
            elide: Text.ElideRight
            textFormat: Text.PlainText
            text: card.modelData.summary
          }

          Text {
            Layout.fillWidth: true
            visible: text !== ""
            font.pixelSize: 12
            font.family: Config.bar.fontFamily
            color: Theme.fg
            wrapMode: Text.WordWrap
            textFormat: Text.PlainText
            text: card.modelData.body
          }

          RowLayout {
            visible: card.actions.length > 0
            spacing: 6

            Repeater {
              model: card.actions

              delegate: Rectangle {
                id: actionButton
                required property var modelData

                implicitWidth: actionLabel.implicitWidth + 16
                implicitHeight: 24
                radius: 4
                color: "transparent"
                border.width: 1
                border.color: Theme.accent

                Text {
                  id: actionLabel
                  anchors.centerIn: parent
                  font.pixelSize: 12
                  font.family: Config.bar.fontFamily
                  color: Theme.accent
                  textFormat: Text.PlainText
                  text: actionButton.modelData.text
                }

                MouseArea {
                  anchors.fill: parent
                  onClicked: actionButton.modelData.invoke()
                }
              }
            }
          }
        }
      }
    }
  }

  Timer {
    running: !card.critical && !card.hovered && interval > 0
    interval: {
      const sec = card.modelData.expireTimeout
      if (sec === 0) return 0
      return (sec > 0 ? sec : 5) * 1000
    }
    onTriggered: Notifications.dismiss(card.modelData)
  }
}
