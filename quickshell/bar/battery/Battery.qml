import Quickshell.Io
import QtQuick
import qs.util
import qs.util.shadows

Row {
    spacing: 2

    property int capacity
    property string status
    FileView {
        id: capacityFile
        path: "/sys/class/power_supply/BAT1/capacity"
        onLoaded: capacity = Number(text())
    }
    FileView {
        id: statusFile
        path: "/sys/class/power_supply/BAT1/status"
        onLoaded: status = text().trim()
    }
    Timer {
        interval: 1000; running: true; repeat: true
        onTriggered: {
            capacityFile.reload()
            statusFile.reload()
        }
    }

    Text {
        text: `${parent.capacity}%`
        font.pixelSize: 11
        anchors.verticalCenter: parent.verticalCenter
    }
    PlugIcon {
        anchors.verticalCenter: parent.verticalCenter
        width: Theme.barHeight; height: Theme.barHeight
        visible: parent.status != "Discharging"
    }
    BatIcon {
        anchors.verticalCenter: parent.verticalCenter
        width: Theme.barHeight; height: Theme.barHeight
        capacity: parent.capacity
        charging: parent.status == "Charging"
    }
}
