import Quickshell
import Quickshell.Hyprland
import Quickshell.Networking
import QtQuick
import qs.util

Item {
    width: Theme.barHeight; height: Theme.barHeight
    anchors.verticalCenter: parent.verticalCenter

    MouseArea {
        id: hitbox
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onPressed: {
            Hyprland.dispatch("hl.dsp.window.close({ window = \"class:^nmtui$\" })")
            Quickshell.execDetached([
                "uwsm", "app", "-s", "a", "--", "kitty",
                "-o", "remember_window_size=no", "-o", "initial_window_width=74c", "-o", "initial_window_height=28c",
                "-o", "confirm_os_window_close=0",
                "--class", "nmtui",
                "-e", "nmtui"
            ])
        }
    }

    property NetworkDevice connectedDevice: Networking.devices.values.find(d => d.connected) ?? null
    StatusIcon {
        symbol: {
            if (connectedDevice === null) return "offline"
            switch (connectedDevice.type) {
                case DeviceType.Wired: return "wired"
                case DeviceType.Wifi: return "wifi"
            }
            return ""
        }
        noInternet: Networking.connectivity !== NetworkConnectivity.Full

        anchors.centerIn: parent
        anchors.fill: parent
    }
}
