import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Notifications
import qs.services

import "../../../config/config.js" as Config

Item {
  id: card
  required property int index
  required property string summary
  required property string body
  required property string appName
  required property string appIcon
  required property string image
  required property int urgency
  required property string time

  readonly property var prev: index > 0 ? Notifications.historyModel.get(index - 1) : null
  readonly property bool firstOfApp: !prev || prev.appName !== card.appName

  readonly property bool critical: card.urgency === NotificationUrgency.Critical
  readonly property bool low: card.urgency === NotificationUrgency.Low

  width: ListView.view ? ListView.view.width : 360
  implicitHeight: content.implicitHeight
  height: implicitHeight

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
        visible: card.appIcon !== "" && status === Image.Ready
        source: card.appIcon !== "" ? Quickshell.iconPath(card.appIcon, true) : ""
      }

      Text {
        Layout.fillWidth: true
        font.pixelSize: 11
        font.family: Config.bar.fontFamily
        color: Theme.fg
        elide: Text.ElideRight
        textFormat: Text.PlainText
        text: card.appName || "Notification"
      }
    }

    Rectangle {
      id: cardBody
      Layout.fillWidth: true
      Layout.preferredHeight: bodyLayout.implicitHeight + 20
      color: Theme.dark_8
      border.width: 2
      border.color: card.critical ? Theme.urgent : card.low ? Theme.muted : Theme.accent
      radius: 4

      MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.RightButton | Qt.MiddleButton
        onClicked: Notifications.cleanHistoryNotification(card.index)
      }

      RowLayout {
        id: bodyLayout
        anchors.fill: parent
        anchors.margins: 10
        spacing: 10

        Image {
          Layout.preferredWidth: 36
          Layout.preferredHeight: 36
          Layout.alignment: Qt.AlignTop
          sourceSize.width: 36
          sourceSize.height: 36
          asynchronous: true
          cache: false
          fillMode: Image.PreserveAspectFit
          visible: source.toString() !== "" && status === Image.Ready
          source: card.image !== "" ? card.image : (card.appIcon !== "" ? Quickshell.iconPath(card.appIcon, true) : "")
        }

        ColumnLayout {
          Layout.fillWidth: true
          spacing: 3

          RowLayout {
            Layout.fillWidth: true
            spacing: 6

            Text {
              Layout.fillWidth: true
              font.pixelSize: 14
              font.bold: true
              font.family: Config.bar.fontFamily
              color: Theme.highlight
              elide: Text.ElideRight
              textFormat: Text.PlainText
              text: card.summary
            }

            Text {
              font.pixelSize: 11
              font.family: Config.bar.fontFamily
              color: Theme.muted
              textFormat: Text.PlainText
              text: card.time
            }

            Text {
              font.pixelSize: 12
              font.family: Config.bar.fontFamily
              color: closeMouse.containsMouse ? Theme.error : Theme.muted
              text: "✕"

              MouseArea {
                id: closeMouse
                anchors.fill: parent
                anchors.margins: -4
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: Notifications.cleanHistoryNotification(card.index)
              }
            }
          }

          Text {
            Layout.fillWidth: true
            visible: text !== ""
            font.pixelSize: 12
            font.family: Config.bar.fontFamily
            color: Theme.fg
            wrapMode: Text.WordWrap
            textFormat: Text.PlainText
            text: card.body
          }
        }
      }
    }
  }
}
