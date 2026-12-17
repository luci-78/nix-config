import Quickshell.Services.Pipewire
import QtQuick
import qs.util
import qs.util.shadows
import qs.statusPopup

Rectangle {
    required property PwNode modelData
    readonly property PwNode sink: modelData

    height: 30 + Theme.padding * 2
    color: Theme.base

    Loader {
        anchors.fill: parent
        active: sink != null && sink?.audio != null

        sourceComponent: Item {
            anchors.fill: parent
            anchors.margins: Theme.padding
            Text {
                anchors.top: parent.top
                anchors.left: parent.left
                anchors.right: volumeText.left
                elide: Text.ElideRight
                clip: true
                text: sink.description ?? sink.name
                font.pointSize: 10
            }
            Text {
                id: volumeText
                anchors.right: volumeIcon.left
                anchors.rightMargin: Theme.padding
                anchors.verticalCenter: volumeIcon.verticalCenter
                text: Math.round(sink.audio.volume * 100)
                font.pointSize: 10
            }
            Volume {
                id: volumeIcon
                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onPressed: sink.audio.muted = !sink.audio.muted
                }
                anchors.top: parent.top
                anchors.right: parent.right
                width: 16
                height: 16
                volume: sink.audio.volume
                muted: sink.audio.muted
            }
            Slider {
                anchors.bottom: parent.bottom
                width: parent.width
                from: 0
                to: 1
                value: sink.audio.volume
                onMoved: sink.audio.volume = value
            }
        }
    }
}
