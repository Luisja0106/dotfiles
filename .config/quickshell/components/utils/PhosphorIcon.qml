import QtQuick

import qs.services

Text {
  id: root
  property string icon: ""
  property int size: 18
  property string type: "bold"

  FontLoader {
    id: phosophorRegular
    source: Qt.resolvedUrl("root:/assets/fonts/Phosphor.ttf")
  }

  FontLoader {
    id: phosophorBold
    source: Qt.resolvedUrl("root:/assets/fonts/Phosphor-Bold.ttf")
  }

  FontLoader {
    id: phosophorFill
    source: Qt.resolvedUrl("root:/assets/fonts/Phosphor-Fill.ttf")
  }

  text: root.icon
  font.family: {
    if(type === "bold") return phosophorBold.name
    else if(type === "fill") return phosophorFill.name
    else return phosophorRegular.name
  }

  font.pixelSize: root.size
  color: Theme.fg
  verticalAlignment: Text.AlignVCenter
  horizontalAlignment: Text.AlignHCenter
}
