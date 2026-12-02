import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import org.mauikit.controls as Maui

Maui.ScrollColumn
{
    readonly property alias updateStatusAction: statusAction

    Action
    {
        id: statusAction
        text: qsTr("Update status")
        icon.name: "view-refresh"
        onTriggered: statusLabel.text = qsTr("Button interaction works.")
    }

    clip: true
    spacing: Maui.Style.space.big

    Maui.SectionHeader
    {
        Layout.fillWidth: true
        text1: qsTr("Actions")
        text2: qsTr("Make operations discoverable with labeled buttons, compact tool actions, and contextual menus.")
        label1.wrapMode: Text.Wrap
        label2.wrapMode: Text.Wrap
    }

    Rectangle
    {
        Layout.fillWidth: true
        color: Maui.Theme.alternateBackgroundColor
        radius: Maui.Style.radiusV
        border.color: Maui.Theme.backgroundColor
        border.width: 1
        implicitHeight: actionsLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: actionsLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Action, Button, and ToolButton")
                text2: qsTr("Define an operation once and expose it through the control that fits the available space.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Labeled action")
                label2.text: qsTr("Trigger the action and watch the status message below.")
                label2.wrapMode: Text.Wrap
                Button { action: statusAction }
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Icon-only variant")
                label2.text: qsTr("This tool button triggers the same Action.")
                label2.wrapMode: Text.Wrap
                ToolButton
                {
                    action: statusAction
                    display: ToolButton.IconOnly
                    ToolTip.text: text
                    ToolTip.visible: hovered
                }
            }
            Label { id: statusLabel; Layout.fillWidth: true; text: qsTr("Ready"); wrapMode: Text.Wrap }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use a labeled Button when the operation needs explanation. Use an icon-only ToolButton for a familiar toolbar action, with a tooltip.")
                label2.wrapMode: Text.Wrap
            }
        }
    }

    Rectangle
    {
        Layout.fillWidth: true
        color: Maui.Theme.alternateBackgroundColor
        radius: Maui.Style.radiusV
        border.color: Maui.Theme.backgroundColor
        border.width: 1
        implicitHeight: buttonStatesLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: buttonStatesLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Button states")
                text2: qsTr("Communicate whether an operation is available, selected, positive, or destructive using the standard style.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Checked state")
                label2.text: qsTr("Keep a persistent option visibly selected.")
                label2.wrapMode: Text.Wrap
                Button { text: qsTr("Pin example"); checkable: true }
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Availability")
                label2.text: qsTr("Enable the example to make its action available.")
                label2.wrapMode: Text.Wrap
                CheckBox { id: actionEnabled; text: qsTr("Enable"); checked: true }
                Button { text: qsTr("Run example"); enabled: actionEnabled.checked; onClicked: statusLabel.text = qsTr("Example action triggered.") }
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Operation status")
                label2.text: qsTr("These sample actions only update the demo message.")
                label2.wrapMode: Text.Wrap
                Button { text: qsTr("Apply"); Maui.Controls.status: Maui.Controls.Positive; onClicked: statusLabel.text = qsTr("Sample changes applied.") }
                Button { text: qsTr("Discard"); Maui.Controls.status: Maui.Controls.Negative; onClicked: statusLabel.text = qsTr("Sample changes discarded.") }
            }

            Label
            {
                Layout.fillWidth: true
                text: statusLabel.text
                wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use checked state for persistent modes, disabled state for unavailable actions, and negative status for destructive operations.")
                label2.wrapMode: Text.Wrap
            }
        }
    }

    Rectangle
    {
        Layout.fillWidth: true
        color: Maui.Theme.alternateBackgroundColor
        radius: Maui.Style.radiusV
        border.color: Maui.Theme.backgroundColor
        border.width: 1
        implicitHeight: menuLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: menuLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Maui.ToolButtonMenu")
                text2: qsTr("Keep secondary actions within reach without crowding the main interface.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Overflow actions")
                label2.text: qsTr("Open the menu and choose an operation.")
                label2.wrapMode: Text.Wrap
                Maui.ToolButtonMenu
                {
                    icon.name: "overflow-menu"
                    MenuItem { action: statusAction }
                    MenuItem { text: qsTr("Reset status"); onTriggered: statusLabel.text = qsTr("Ready") }
                }
            }

            Label
            {
                Layout.fillWidth: true
                text: statusLabel.text
                wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use ToolButtonMenu for related secondary operations. Keep frequent actions directly accessible.")
                label2.wrapMode: Text.Wrap
            }
        }
    }
}
