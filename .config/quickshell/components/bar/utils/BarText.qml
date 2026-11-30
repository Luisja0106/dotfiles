import QtQuick

import "../../../config/config.js" as Config

Text {
  color: Config.colors.fg

  font {
    pixelSize: Config.bar.fontSize
    family: Config.bar.fontFamily
    bold: true
  }
}
