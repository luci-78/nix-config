import QtQuick
import QtQuick.Controls as QtQuickControls
import qs.util

QtQuickControls.Slider {
    id: slider
    background: Rectangle {
        anchors.verticalCenter: slider.verticalCenter
        width: slider.width
        height: 4
        color: slider.activeFocus ? Theme.surface1 : Theme.surface0
        border.color: Theme.crust
        border.width: 1
        Rectangle {
            width: slider.visualPosition * parent.width
            height: parent.height
            color: Theme.mauve
        }
    }

    handle: Rectangle {
        anchors.verticalCenter: slider.verticalCenter
        x: slider.leftPadding + slider.visualPosition * (slider.availableWidth - width)
        implicitWidth: 12
        implicitHeight: 12
        color: slider.activeFocus ? Theme.overlay2 : Theme.overlay0
        border.color: Theme.crust
        border.width: 1
    }
}
