import Quickshell
import QtQuick

PopupWindow {
    anchor.window: bar
    anchor.rect.y: bar.height + Theme.padding
    required property var xAnchor
    onVisibleChanged: anchor.rect.x = bar.itemPosition(xAnchor).x + xAnchor.width / 2 - width / 2
    grabFocus: true
    Keys.onEscapePressed: visible = false
    function open() {
        visible = true
        scope.forceActiveFocus()
    }

    Rectangle {
        anchors.fill: parent
        color: Theme.crust
        border.color: Theme.mauve
        border.width: 1
    }

    default property alias content: popupContentRoot.data
    FocusScope {
        id: scope
        anchors.fill: parent
        focus: true
        Keys.onEscapePressed: popup.visible = false
        Item {
            id: popupContentRoot
            anchors.fill: parent
            anchors.margins: Theme.padding
            clip: true
        }
    }
}
