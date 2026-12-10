import Quickshell
import QtQuick
import Quickshell.Services.Pipewire
import QtQuick.Controls
import qs.util
import qs.util.shadows
import qs.statusPopup

Item {
    id: soundWidget
    width: Theme.barHeight; height: Theme.barHeight
    anchors.verticalCenter: parent.verticalCenter

    MouseArea {
        id: hitbox
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onPressed: popup.open()
    }

    QtObject {
        id: defaultSink
        readonly property PwNode sink: Pipewire.defaultAudioSink
        property real volume: sink?.audio?.volume ?? 0
        Behavior on volume { NumberAnimation { duration: 500; easing.type: Easing.OutCubic } }
        property bool muted: sink?.audio?.muted ?? false
    }
    PwObjectTracker { objects: [ defaultSink.sink] }
    ScriptModel {
        id: streamModel
        values: Pipewire.nodes.values.filter(n => n.isStream && n.audio)
    }
    PwObjectTracker { objects: streamModel.values }

    Volume {
        anchors.fill: parent
        volume: defaultSink.volume
        muted: defaultSink.muted
    }

    BarPopup {
        id: popup
        xAnchor: soundWidget
        implicitWidth: 256
        implicitHeight: Math.min(256, streamList.contentHeight + Theme.padding * 2)
        ListView {
            anchors.fill: parent
            id: streamList
            model: streamModel
            spacing: Theme.padding
            ScrollBar.vertical: ScrollBar {
                visible: streamList.contentHeight > streamList.height
                contentItem: Rectangle {
                    implicitWidth: 6
                    implicitHeight: 100
                    color: parent.pressed ? Theme.overlay2 : (parent.hovered ? Theme.overlay1 : Theme.overlay0)
                }
            }
            delegate: StreamAudioCard {
                implicitWidth: {
                    const scrollbar = streamList.ScrollBar.vertical
                    const scrollbarMargin = scrollbar.visible ? scrollbar.width + Theme.padding / 2 : 0
                    return streamList.width - scrollbarMargin
                }
            }
        }
    }
}
