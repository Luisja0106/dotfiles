import Quickshell
import Quickshell.Hyprland
import QtQuick
import qs.services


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
 height: showNumber ? 20 : 10
 radius: height / 2

 color: {
   if(isCurrentWorkspace) return Theme.accent
   if(isUrgentWorkspace) return Theme.urgent
   if(hovered) return Theme.white
   if(ws) return Theme.highlight
   return Theme.muted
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
