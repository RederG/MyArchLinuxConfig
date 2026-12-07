import QtQuick
import QtQuick.Layouts

Rectangle {
    id: clock_viewer

    required property int height_model
    required property real rect_corner_radius
    property bool hovered

    implicitHeight: height_model
    implicitWidth: time_and_date.implicitWidth + 20

    radius: rect_corner_radius

    Behavior on implicitWidth {
        PropertyAnimation {
            easing.type: Easing.Bezier
        }
    }

    RowLayout {
        id: time_and_date

        x: Math.floor((clock_viewer.implicitWidth) / 2 - time_and_date.implicitWidth / 2)
        y: (clock_viewer.implicitHeight) / 2 - time_and_date.implicitHeight / 2

        Text {
            id: time_text
            text: TimeGetter.time

            anchors.left: parent.anchors.left

            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 14
            color: "white"
        }

        Text {
            id: date_text
            text: " - " + TimeGetter.date

            anchors.left: parent.anchors.left

            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 14
            color: "white"

            visible: clock_viewer.hovered
        }
    }

    MouseArea {
        anchors.fill: clock_viewer
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onContainsMouseChanged: clock_viewer.hovered = this.containsMouse
    }
}