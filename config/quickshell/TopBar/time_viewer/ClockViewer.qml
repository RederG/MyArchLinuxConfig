import QtQuick
import QtQuick.Layouts

Rectangle {
    id: clock_viewer

    required property int height_model
    required property real rect_corner_radius

    implicitHeight: height_model
    implicitWidth: time_and_date.implicitWidth + 20

    radius: rect_corner_radius

    RowLayout {
        id: time_and_date

        anchors.centerIn: parent

        Text {
            id: time_text
            text: TimeGetter.time + ", " + TimeGetter.date

            anchors.left: parent.anchors.left

            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 14
            color: "white"
        }
    }
}