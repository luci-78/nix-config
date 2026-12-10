import Quickshell
import QtQuick
import qs.bar.battery
import qs.bar.internet
import qs.bar.sound
import qs.bar.time
import qs.util

PanelWindow {
    id: bar
    anchors {
        top: true
        left: true
        right: true
    }

    color: Theme.crust
    implicitHeight: Theme.barHeight

    Time {
        anchors.centerIn: parent
    }

    Row {
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        spacing: Theme.padding
        padding: Theme.padding

        Sound {}
        Battery {}
        Internet {}
    }
}
