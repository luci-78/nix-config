import Quickshell
import QtQuick
import qs.bar.time
import qs.bar.battery
import qs.util

PanelWindow {
    anchors {
        top: true
        left: true
        right: true
    }

    color: Theme.crust;
    implicitHeight: 16

    Time {
        anchors.centerIn: parent
    }

    Row {
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        spacing: 3

        Battery {}
    }
}
