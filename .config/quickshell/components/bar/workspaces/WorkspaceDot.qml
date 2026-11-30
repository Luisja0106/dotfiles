import Quickshell
import Quickshell.Hyprland
import QtQuick


import "../../../config/config.js" as Config

Rectangle {
 id: dot
 
 required property int modelData
 property var ws: Hyprland.workspaces.values.find(w => w.id === modelData)
 property bool isCurrentWorkspace: ws?.focused ?? false
 property bool isUrgentWorkspace: ws?.urgent ?? false
 readonly property bool isExtraWs: modelData > workspaces.workspacesIds.length
 property bool hovered: false
 readonly property bool showNumber: isCurrentWorkspace || isUrgentWorkspace || hovered || isExtraWs

 anchors.verticalCenter: parent.verticalCenter
 width: {
   if(isCurrentWorkspace) return 30
   if(showNumber) return 20
   return 10
 }
 height: showNumber ? 15 : 10
 radius: height / 2

 color: {
   if(isCurrentWorkspace) return Config.colors.accent
   if(isUrgentWorkspace) return Config.colors.urgent
   if(hovered) return Config.colors.white
   if(ws) return Config.colors.highlight
   return Config.colors.muted
 }

 Behavior on width { NumberAnimation { duration: 150 } }
 Behavior on color { ColorAnimation { duration: 150 } }

 Text {
   anchors.centerIn: parent
   visible: dot.showNumber
   text: dot.modelData.toString()
   font {
     pixelSize: 14
     bold: true
     family: Config.bar.fontFamily
   }
 }
 MouseArea {
   anchors {
     fill: parent
     margins: -3
   }
   hoverEnabled: true
   cursorShape: Qt.PointingHandCursor
   onClicked: workspaces.focusWorkspace(dot.modelData)
   onContainsMouseChanged: dot.hovered = containsMouse
 }
}
