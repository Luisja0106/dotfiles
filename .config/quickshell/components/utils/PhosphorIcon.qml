import QtQuick

import qs.services

Text {
  id: root
  property string icon: ""
  property int size: 18
  property string type: "bold"

  text: root.icon
  font.family: {
    if (type === "bold") return Theme.phosphorBoldFont
    if (type === "fill") return Theme.phosphorFillFont
    return Theme.phosphorRegularFont
  }

  font.pixelSize: root.size
  color: Theme.fg
  verticalAlignment: Text.AlignVCenter
  horizontalAlignment: Text.AlignHCenter
}
