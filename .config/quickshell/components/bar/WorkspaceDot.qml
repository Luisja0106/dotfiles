import Quickshell
import Quickshell.Hyprland
import QtQuick


import "../../config/config.js" as Config

Rectangle {
 id: dot
 
 required property int modelData
 property var ws: Hyprland.workspaces.values.find(w => w.id === modelData)
 property bool isCurrentWorkspace: ws?.focused ?? false
 property bool isUrgentWorkspace: ws?.urgent ?? false
 property bool hovered: false

 anchors.verticalCenter: parent.verticalCenter
 width: isCurrentWorkspace ? 30 : 10
 height: isCurrentWorkspace ? 15 : 10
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
   visible: dot.isCurrentWorkspace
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
   onClicked: Hyprland.dispatch(`hl.dsp.focus({workspace = "${dot.modelData.toString()}"})`)
   onContainsMouseChanged: dot.hovered = containsMouse
 }
}
