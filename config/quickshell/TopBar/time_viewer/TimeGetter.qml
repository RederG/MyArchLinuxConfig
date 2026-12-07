pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root
    property string date
    property string time

    Process {
        id: date_getter_proc
        command: ["date", "+%a %d %b %y"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: root.date = this.text.trim()
        }
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: date_getter_proc.running = true
    }

    Process {
        id: time_getter_proc
        command: ["date", "+%H:%M"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: root.time = this.text.trim()
        }
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: time_getter_proc.running = true
    }
}