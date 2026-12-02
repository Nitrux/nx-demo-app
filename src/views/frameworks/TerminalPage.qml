import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import org.mauikit.controls as Maui
import org.mauikit.filebrowsing as FB
import org.mauikit.terminal as Term

Maui.ScrollColumn
{
    id: control
    readonly property bool terminalReadOnly: true
    property string terminalColorScheme: "Nitrux"
    readonly property list<Action> showcaseActions: [startAction, findAction, clearAction]

    Action
    {
        id: startAction
        text: qsTr("Start terminal")
        icon.name: "utilities-terminal"
        enabled: false
    }

    Action
    {
        id: findAction
        text: qsTr("Find in terminal")
        icon.name: "edit-find"
        enabled: false
    }

    Action
    {
        id: clearAction
        text: qsTr("Clear terminal display")
        icon.name: "edit-clear"
        enabled: false
    }

    clip: true
    spacing: Maui.Style.space.big

    Maui.SectionHeader
    {
        Layout.fillWidth: true
        text1: qsTr("MauiKit Terminal")
        text2: qsTr("Preview the native terminal display and its color schemes without starting a shell.")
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
        implicitHeight: terminalLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: terminalLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Term.QMLTermWidget")
                text2: qsTr("Display the native terminal surface without launching a command interpreter.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Shell session")
                label2.text: qsTr("Display-only preview. No shell is running and no commands can be entered.")
                label2.wrapMode: Text.Wrap
                Button { action: startAction }
            }
            CheckBox
            {
                text: qsTr("Read-only terminal")
                checked: control.terminalReadOnly
                enabled: false
            }
            Loader
            {
                id: terminalLoader
                Layout.fillWidth: true
                Layout.preferredHeight: control.availableHeight
                active: true
                sourceComponent: Term.QMLTermWidget
                {
                    enabled: false
                    readOnly: true
                    font: Maui.Style.monospacedFont
                    colorScheme: control.terminalColorScheme
                    session: Term.QMLTermSession {}
                }
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("This display-only example uses QMLTermWidget with an unstarted QMLTermSession. It does not accept input, access the clipboard, or execute commands.")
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
        implicitHeight: terminalColorsLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: terminalColorsLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Term.ColorSchemesPage")
                text2: qsTr("Preview the framework color schemes and apply a selection to the terminal.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Term.ColorSchemesPage
            {
                Layout.fillWidth: true
                Layout.preferredHeight: control.availableHeight
                currentColorScheme: control.terminalColorScheme
                onCurrentColorSchemeChanged: control.terminalColorScheme = currentColorScheme
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Choose a scheme to change the appearance of this passive display. This does not start a shell or change the desktop theme.")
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
        implicitHeight: terminalApiLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: terminalApiLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Terminal backend API")
                text2: qsTr("The session and display types support an application-owned terminal interface.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Terminal.session / Terminal.kterminal")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Access the QMLTermSession and QMLTermWidget used by the complete control.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("QMLTermSession.startShellProgram()")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Start the configured shell. Terminal calls this automatically when the control is created.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("QMLTermSession.changeDir(directory) / sendText(text)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Change the shell directory or send text to its input. Sending a newline can execute a command.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("QMLTermSession.clearScreen() / search(regexp, startLine, startColumn, forwards)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Clear the terminal display or search its scrollback.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("QMLTermSession.currentDir / foregroundProcessName / hasActiveProcess")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Inspect the session location and foreground process state.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("QMLTermWidget.font / colorScheme")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Configure terminal text and palette through the display object.")
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("These entries describe the exported API; reading them does not invoke an operation.")
                label2.wrapMode: Text.Wrap
            }
        }
    }
}
