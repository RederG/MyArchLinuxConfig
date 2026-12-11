import Quickshell.Hyprland
import QtQuick
import QtQuick.Controls

Item {
    id: root 

    required property int workspace_id
    required property int height_model
    required property real rect_corner_radius

    property int workspace_button_height: height_model
    property int workspace_button_width: workspace_button_height * 2
    property int workspace_button_width_no_active: height_model
    readonly property string active_workspace_color: '#ab0084ff' // '#005eff'
    readonly property string not_active_workspace_color: "transparent"

    implicitHeight: workspace_button_height
    implicitWidth: workspace_button_width

    Button {
        id: button
        text: parent.workspace_id + 1
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 16

        property string background_color: parent.not_active_workspace_color
        property string text_color: "black"

        palette.buttonText: text_color

        implicitHeight: parent.implicitHeight
        implicitWidth: parent.implicitWidth

        background: Rectangle {
            color: button.background_color
            radius: root.rect_corner_radius
            // transitions: Transition {
            //     PropertyAnimation {
            //         property: "width"
            //         easing.type: Easing.InQuart
            //     }
            // }
        }

        Behavior on implicitWidth {
            PropertyAnimation {
                easing.type: Easing.Bezier
                duration: 250
            }
        }

        Behavior on x {
            PropertyAnimation {
                easing.type: Easing.Bezier
                duration: 250
            }
        }

        //MouseArea {
        //    anchors.fill: parent
        //    hoverEnabled: true
        //    cursorShape: Qt.PointingHandCursor
        //}

        onClicked: {
            Hyprland.dispatch("hl.dsp.focus({ workspace = " + (parent.workspace_id + 1) + " })")
        }
    }

    Timer {
        interval: 100
        repeat: true
        running: true

        onTriggered: {
            let workspace_max_id = 0
            let index = 0
            let found = false

            for(let i = 0; i < Hyprland.workspaces.values.length; i++) {
                let workspace = Hyprland.workspaces.values[i]
                if(workspace_max_id < workspace.id) {
                    workspace_max_id = workspace.id
                }
                if(workspace.id == (parent.workspace_id + 1)) {
                    index = i
                    found = true

                    if(workspace.toplevels.values.length == 0) {
                        button.text_color = "black"
                    } else {
                        button.text_color = "white"
                    }
                }
            }
            if(found) {
                if(Hyprland.workspaces.values[index].active) {
                    button.background_color = parent.active_workspace_color
                    button.implicitHeight = parent.workspace_button_height
                    button.implicitWidth = parent.workspace_button_width
                    parent.implicitHeight = parent.workspace_button_height
                    parent.implicitWidth = parent.workspace_button_width
                } else {
                    button.background_color = parent.not_active_workspace_color
                    button.implicitHeight = parent.workspace_button_height
                    button.implicitWidth = parent.workspace_button_width_no_active
                    parent.implicitHeight = parent.workspace_button_height
                    parent.implicitWidth = parent.workspace_button_width_no_active
                }
            } else if((parent.workspace_id + 1) <= workspace_max_id) {
                button.background_color = parent.not_active_workspace_color
                button.implicitHeight = parent.workspace_button_height
                button.implicitWidth = parent.workspace_button_width_no_active
                parent.implicitHeight = parent.workspace_button_height
                parent.implicitWidth = parent.workspace_button_width_no_active
            } else {
                button.implicitHeight = 0
                button.implicitWidth = 0
                parent.implicitHeight = 0
                parent.implicitWidth = 0
            }
        }
    }
}