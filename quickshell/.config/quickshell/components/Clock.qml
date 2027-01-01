pragma ComponentBehavior: Bound
import QtQuick
import qs.services
import qs.config

Text {
    text: TimeService.format("h:mm AP")

    font.family: Config.font
    font.pixelSize: Config.fontSizeNormal
    font.bold: true

    color: Config.textColor
}
