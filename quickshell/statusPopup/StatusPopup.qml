import Quickshell
import QtQuick
import Quickshell.Io
import Quickshell.Services.Pipewire
import Quickshell.Wayland
import qs.util

PanelWindow {
    id: statusPopup
    implicitWidth: 256
    implicitHeight: 32

    mask: Region {}
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.None

    anchors.bottom: true
    margins.bottom: Math.round(screen.height * (1 / 3) - implicitHeight / 2)
    exclusionMode: ExclusionMode.Ignore

    visible: false
    property string focused: "volume"

    function show(newFocus: string) {
        statusPopup.focused = newFocus
        visible = true
        visibleTimer.restart()
    }
    Timer {
        id: visibleTimer
        interval: 1000
        onTriggered: visible = false
    }

    QtObject {
        id: status
        property real rawBrightness
        property real maxBrightness
        property real brightness: rawBrightness / maxBrightness
        Behavior on brightness { NumberAnimation { duration: 500; easing.type: Easing.OutCubic } }
        onRawBrightnessChanged: statusPopup.show("brightness")

        property real rawKbdBrightness
        property real maxKbdBrightness
        property real kbdBrightness: rawKbdBrightness / maxKbdBrightness
        Behavior on kbdBrightness { NumberAnimation { duration: 500; easing.type: Easing.OutCubic } }
        onRawKbdBrightnessChanged: statusPopup.show("kbdBrightness")

        readonly property PwNode sink: Pipewire.defaultAudioSink
        property real volume: sink?.audio?.volume ?? 0
        Behavior on volume { NumberAnimation { duration: 500; easing.type: Easing.OutCubic } }
        property bool muted: sink?.audio?.muted ?? false
        onVolumeChanged: statusPopup.show("volume")
        onMutedChanged: statusPopup.show("volume")
    }

    FileView {
        path: "/sys/class/backlight/intel_backlight/brightness"
        watchChanges: true; onFileChanged: reload()
        onLoaded: status.rawBrightness = Number(text())
    }
    FileView {
        path: "/sys/class/backlight/intel_backlight/max_brightness"
        onLoaded: status.maxBrightness = Number(text())
    }

    FileView {
        id: kbdBrightnessFile
        path: "/sys/class/leds/chromeos::kbd_backlight/brightness"
        watchChanges: true; onFileChanged: reload()
        onLoaded: status.rawKbdBrightness = Number(text())
    }
    // because kbd brightness is changed directly by firmware on framework, no modify events trigger for when it's changed
    Timer {
        interval: 250; running: true; repeat: true
        onTriggered: kbdBrightnessFile.reload()
    }
    FileView {
        path: "/sys/class/leds/chromeos::kbd_backlight/max_brightness"
        onLoaded: status.maxKbdBrightness = Number(text())
    }
    PwObjectTracker {
        objects: status.sink ? [status.sink] : []
    }

    Rectangle {
        anchors.fill: parent
        color: Theme.crust
        border.color: Theme.mauve
        border.width: 1

        Item {
            id: statusIcon
            implicitWidth: parent.height * 0.85
            implicitHeight: parent.height * 0.85
            anchors {
                verticalCenter: parent.verticalCenter
                left: parent.left
                margins: Theme.padding
            }
            Volume {
                visible: statusPopup.focused == "volume"
                anchors.fill: parent
                volume: status.volume
                muted: status.muted
            }
            Brightness {
                visible: statusPopup.focused == "brightness"
                anchors.fill: parent
                brightness: status.brightness
            }
            Keyboard {
                visible: statusPopup.focused == "kbdBrightness"
                anchors.fill: parent
                kbdBrightness: status.kbdBrightness
            }
        }

        Rectangle {
            id: mainBar
            anchors {
                top: parent.top
                bottom: parent.bottom
                right: parent.right
                left: statusIcon.right
                margins: 12
            }
            color: Theme.overlay0
            Rectangle {
                anchors.fill: parent
                anchors.rightMargin: (mainBar.width * (1 - status[statusPopup.focused]))
                color: Theme.mauve
            }
        }
    }
}
