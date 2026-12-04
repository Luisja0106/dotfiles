import Quickshell
import Quickshell.Hyprland
import QtQuick
import qs.components.bar.utils
import qs.services

PopupWindow {
  id: trayMenu

  required property Item target
  required property var rootMenu
  property var menuStack: []
  readonly property var activeMenu: menuStack.length > 0 ? menuStack[menuStack.length - 1] : rootMenu

  signal closeRequested()

  anchor.item: target
  anchor.edges: Edges.Bottom
  anchor.gravity: Edges.Bottom

  implicitWidth: background.implicitWidth
  implicitHeight: background.implicitHeight + 8
  color: "transparent"
  visible: true

  HyprlandFocusGrab {
    active: trayMenu.visible
    windows: [trayMenu]
    onCleared: trayMenu.closeRequested()
  }

  QsMenuOpener {
    id: opener
    menu: trayMenu.activeMenu
  }

  Rectangle {
    id: background
    y: 8
    implicitWidth: Math.max(180, menuColumn.implicitWidth + 16)
    implicitHeight: menuColumn.implicitHeight + 16
    radius: 12
    color: Theme.dark_9
    border {
      width: 1
      color: Theme.accent
    }

    Column {
      id: menuColumn
      anchors.centerIn: parent
      width: parent.width - 16
      spacing: 2

      Rectangle {
        visible: trayMenu.menuStack.length > 0
        width: parent.width
        height: visible ? 28 : 0
        radius: 6
        color: backMouse.containsMouse ? Theme.surface : "transparent"

        Row {
          anchors {
            verticalCenter: parent.verticalCenter
            left: parent.left
            leftMargin: 8
          }
          spacing: 6

          BarText {
            text: "󰅁"
            color: Theme.accent
          }

          BarText {
            text: "Back"
            color: Theme.highlight
          }
        }

        MouseArea {
          id: backMouse
          anchors.fill: parent
          hoverEnabled: true
          cursorShape: Qt.PointingHandCursor
          onClicked: trayMenu.menuStack = trayMenu.menuStack.slice(0, -1)
        }
      }

      Repeater {
        model: opener.children

        delegate: Item {
          id: entryDelegate
          required property var modelData
          readonly property bool isSep: modelData.isSeparator

          width: menuColumn.width
          implicitWidth: isSep ? 0 : Math.min(300, entryRow.implicitWidth + 16 + (modelData.hasChildren ? 18 : 0))
          height: isSep ? 9 : 28

          Rectangle {
            visible: entryDelegate.isSep
            anchors {
              verticalCenter: parent.verticalCenter
              left: parent.left
              right: parent.right
              leftMargin: 6
              rightMargin: 6
            }
            height: 1
            color: Theme.dark_7
          }

          Rectangle {
            visible: !entryDelegate.isSep
            anchors.fill: parent
            radius: 6
            color: itemMouse.containsMouse && entryDelegate.modelData.enabled
              ? Theme.surface
              : "transparent"

            Row {
              id: entryRow
              anchors {
                verticalCenter: parent.verticalCenter
                left: parent.left
                leftMargin: 8
              }
              spacing: 8

              BarText {
                visible: entryDelegate.modelData.buttonType !== QsMenuButtonType.None
                text: {
                  const checked = entryDelegate.modelData.checkState === Qt.Checked
                  if (entryDelegate.modelData.buttonType === QsMenuButtonType.RadioButton) {
                    return checked ? "󰝥" : "󰝦"
                  }
                  return checked ? "󰄲" : "󰄱"
                }
                color: entryDelegate.modelData.checkState === Qt.Checked
                  ? Theme.accent
                  : Theme.muted
              }

              BarText {
                id: entryLabel
                width: Math.min(implicitWidth, menuColumn.width - 16
                  - (entryDelegate.modelData.buttonType !== QsMenuButtonType.None ? 24 : 0)
                  - (entryDelegate.modelData.hasChildren ? 18 : 0))
                text: entryDelegate.modelData.text
                  .replace(/&&/g, "\u0000")
                  .replace(/&/g, "")
                  .replace(/\u0000/g, "&")
                color: entryDelegate.modelData.enabled ? Theme.fg : Theme.muted
                elide: Text.ElideRight
              }
            }

            BarText {
              visible: entryDelegate.modelData.hasChildren
              anchors {
                verticalCenter: parent.verticalCenter
                right: parent.right
                rightMargin: 8
              }
              text: "󰅂"
              color: Theme.highlight
            }

            MouseArea {
              id: itemMouse
              anchors.fill: parent
              enabled: entryDelegate.modelData.enabled
              hoverEnabled: true
              cursorShape: enabled ? Qt.PointingHandCursor : Qt.ArrowCursor

              onClicked: {
                if (entryDelegate.modelData.hasChildren) {
                  trayMenu.menuStack = trayMenu.menuStack.concat([entryDelegate.modelData])
                  return
                }
                entryDelegate.modelData.triggered()
                trayMenu.closeRequested()
              }
            }
          }
        }
      }
    }
  }
}
