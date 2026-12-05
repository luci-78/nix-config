import Quickshell
import Quickshell.Io
import QtQuick
import qs.util

Row {
    spacing: 3;
    Text {
        color: Theme.text
        text: Qt.formatDateTime(clock.date, "ddd M-d-yy h:mmAP").toLocaleLowerCase()
        SystemClock {
            id: clock
            precision: SystemClock.Seconds
        }
    }

    Text {
        id: clock2
        color: "#bac2de"
        font.pixelSize: 12
        anchors.bottom: parent.bottom
        padding: 1
        text: "X:XXpm"
        Process {
            running: true
            command: [ "sh", "-c", "
                export TZ=Europe/Budapest
                while true; do
                    date +%l:%M%P
                    sleep 1
                done" ]
            stdout: SplitParser { onRead: data => { clock2.text = data.trim() } }
        }
    }
}
