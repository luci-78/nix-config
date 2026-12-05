import Quickshell
import Quickshell.Io
import Quickshell.Services.UPower
import QtQuick
import qs.util

Row {
    spacing: 2
    padding: 3

    property int capacity
    FileView {
        path: "/sys/class/power_supply/BAT1/capacity"
        watchChanges: true; onFileChanged: reload()
        onLoaded: capacity = Number(text())
    }

    property string status
    FileView {
        id: statusFile
        path: "/sys/class/power_supply/BAT1/status"
        onLoaded: status = text().trim()
    }
    Timer {
        interval: 1000; running: true; repeat: true
        onTriggered: statusFile.reload()
    }

    Text {
        color: Theme.text
        text: `${parent.capacity}%`
        font.pixelSize: 11
        anchors.verticalCenter: parent.verticalCenter
    }
    PlugIcon {
        anchors.verticalCenter: parent.verticalCenter
        width: 16; height: 16
        visible: parent.status != "Discharging"
    }
    BatIcon {
        anchors.verticalCenter: parent.verticalCenter
        width: 16; height: 16
        capacity: parent.capacity
        charging: parent.status == "Charging"
    }
}
