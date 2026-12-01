import QtQuick
import qs.services

import "../../../config/config.js" as Config

Text {
  color: Theme.fg

  font {
    pixelSize: Config.bar.fontSize
    family: Config.bar.fontFamily
    bold: true
  }
}
