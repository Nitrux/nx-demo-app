import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import org.mauikit.controls as Maui

Maui.ScrollColumn
{
    readonly property alias openDialogAction: dialogAction

    Action
    {
        id: dialogAction
        text: qsTr("Open MauiKit dialog")
        icon.name: "dialog-information"
        onTriggered: demoDialog.open()
    }

    clip: true
    spacing: Maui.Style.space.big

    Maui.SectionHeader
    {
        Layout.fillWidth: true
        text1: qsTr("Dialogs and feedback")
        text2: qsTr("Explain operations and report their outcomes without losing the surrounding task.")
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
        implicitHeight: dialogLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: dialogLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Maui.InfoDialog")
                text2: qsTr("Present information with a standard header, scrollable content, and a consistent dialog action.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Information dialog")
                label2.text: qsTr("Open the dialog, resize the window, then dismiss it with its standard Close action.")
                label2.wrapMode: Text.Wrap
                Button { action: dialogAction }
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use InfoDialog for information that needs focused attention. Keep extra content inside its default scrolling area and use standard dialog actions.")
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
        implicitHeight: feedbackLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: feedbackLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Maui.FlexSectionItem feedback")
                text2: qsTr("Keep a warning, error, or success message beside the content it explains.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Message state")
                label2.text: qsTr("Compare the standard emblems and status colors.")
                label2.wrapMode: Text.Wrap
                ComboBox { id: feedbackChoice; model: [qsTr("Warning"), qsTr("Error"), qsTr("Success")] }
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: ["emblem-warning", "emblem-error", "emblem-default"][feedbackChoice.currentIndex]
                Maui.Controls.status: [Maui.Controls.Neutral, Maui.Controls.Negative, Maui.Controls.Positive][feedbackChoice.currentIndex]
                label1.color: [Maui.Theme.textColor, Maui.Theme.negativeTextColor, Maui.Theme.textColor][feedbackChoice.currentIndex]
                label1.text: [qsTr("Review this setting"), qsTr("Check the entered value"), qsTr("The value is ready")][feedbackChoice.currentIndex]
                label2.text: [qsTr("This example needs your attention before continuing."), qsTr("Enter a valid value and try the operation again."), qsTr("The sample value passed validation.")][feedbackChoice.currentIndex]
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use inline feedback for correctable input and local status. Choose an emblem and status that match the message rather than opening a modal alert.")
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
        implicitHeight: progressLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: progressLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Maui.ProgressIndicator")
                text2: qsTr("Show that work is continuing when the duration is unknown.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            CheckBox { id: operationRunning; text: qsTr("Simulate an operation"); checked: false }
            Maui.ProgressIndicator { Layout.fillWidth: true; visible: operationRunning.checked }
            Label { Layout.fillWidth: true; text: operationRunning.checked ? qsTr("Working…") : qsTr("Ready"); wrapMode: Text.Wrap }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use an indeterminate ProgressIndicator while waiting for an operation with no measurable total. Stop showing it when the operation finishes.")
                label2.wrapMode: Text.Wrap
            }
        }
    }

    Maui.InfoDialog
    {
        id: demoDialog
        padding: 0
        spacing: Maui.Style.space.small
        width: parent ? Math.min(implicitWidth, parent.width - leftMargin - rightMargin) : implicitWidth
        height: parent ? Math.min(implicitHeight, parent.height - topMargin - bottomMargin) : implicitHeight
        title: qsTr("MauiKit dialog")
        message: qsTr("The MauiKit dialog and its styled controls loaded successfully.")

        Binding
        {
            target: demoDialog.contentItem
            property: "rightPadding"
            value: Maui.Style.contentMargins + demoDialog.contentItem.effectiveScrollBarWidth
        }

        Binding
        {
            target: demoDialog.footer
            property: "padding"
            value: Maui.Style.contentMargins
        }

        Label
        {
            Layout.fillWidth: true
            text: qsTr("Additional MauiKit content loaded successfully.")
            wrapMode: Text.WordWrap
        }
    }
}
