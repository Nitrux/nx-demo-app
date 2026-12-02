import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import org.mauikit.controls as Maui
import org.mauikit.filebrowsing as FB
import org.mauikit.texteditor as TE

Maui.ScrollColumn
{
    id: control
    readonly property list<Action> showcaseActions: [openAction, saveAsAction, findAction]

    Action
    {
        id: openAction
        text: qsTr("Open text file")
        icon.name: "document-open"
        enabled: true
        onTriggered: openPicker.open()
    }

    Action
    {
        id: saveAsAction
        text: qsTr("Save code as…")
        icon.name: "document-save-as"
        enabled: true
        onTriggered: savePicker.open()
    }

    Action
    {
        id: findAction
        text: qsTr("Find and replace")
        icon.name: "edit-find"
        enabled: true
        checkable: true
        checked: codeEditor.showFindBar
        onTriggered: codeEditor.showFindBar = !codeEditor.showFindBar
    }

    clip: true
    spacing: Maui.Style.space.big

    Maui.SectionHeader
    {
        Layout.fillWidth: true
        text1: qsTr("MauiKit TextEditor")
        text2: qsTr("Edit prose and source code, inspect text without editing, and explore syntax color schemes.")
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
        implicitHeight: simpleEditorLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: simpleEditorLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("TE.SimpleTextEditor")
                text2: qsTr("Add an editable text surface for notes and prose without the code editor gutter.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Text formatting")
                label2.text: qsTr("Select some text before applying bold or italic formatting.")
                label2.wrapMode: Text.Wrap
                Button { text: qsTr("Bold"); checkable: true; checked: simpleEditor.bold; onClicked: simpleEditor.bold = checked }
                Button { text: qsTr("Italic"); checkable: true; checked: simpleEditor.italic; onClicked: simpleEditor.italic = checked }
            }
            TE.SimpleTextEditor
            {
                id: simpleEditor
                Layout.fillWidth: true
                Layout.preferredHeight: control.availableHeight / 2
                body.textFormat: TextEdit.RichText
                text: qsTr("Write a sample note here. Select words to try bold and italic formatting.")
                document.autoSave: false
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use SimpleTextEditor for lightweight editing. This sample stays in memory and does not automatically save changes.")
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
        implicitHeight: codeEditorLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: codeEditorLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("TE.CodeEditor")
                text2: qsTr("Provide syntax highlighting, line numbers, and find-and-replace for source-oriented editing.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Editor actions")
                label2.text: qsTr("Open a text file, save the code to a chosen destination, or show the find-and-replace bar.")
                label2.wrapMode: Text.Wrap
                ToolButton { action: openAction; display: ToolButton.IconOnly; ToolTip.text: text; ToolTip.visible: hovered }
                ToolButton { action: saveAsAction; display: ToolButton.IconOnly; ToolTip.text: text; ToolTip.visible: hovered }
                ToolButton { action: findAction; display: ToolButton.IconOnly; ToolTip.text: text; ToolTip.visible: hovered }
            }
            TE.CodeEditor
            {
                id: codeEditor
                Layout.fillWidth: true
                Layout.preferredHeight: control.availableHeight
                showLineNumbers: true
                document.enableSyntaxHighlighting: true
                document.formatName: "QML"
                document.fontFamily: Maui.Style.monospacedFont.family
                document.autoSave: false
                text: "import QtQuick\n\nItem {\n    property string message: \"Hello, MauiKit\"\n}\n"
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use CodeEditor when line numbers, syntax highlighting, and source editing tools matter. Open replaces this sample; Save As writes the current code only after a destination is selected.")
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
        implicitHeight: textViewerLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: textViewerLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("TE.TextViewer")
                text2: qsTr("Show text with selection and copying while keeping the document read-only.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            TE.TextViewer
            {
                id: textViewer
                Layout.fillWidth: true
                Layout.preferredHeight: control.availableHeight / 2
                body.text: qsTr("This viewer is read-only. Select and copy this text, or use Open text file to preview a local document.")
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use TextViewer for logs, configuration previews, and other text that should not be edited in place. The Open action loads the same selected file into this viewer and CodeEditor.")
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
        implicitHeight: editorColorsLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: editorColorsLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("TE.ColorSchemesPage")
                text2: qsTr("Compare syntax themes and apply the selected palette to the code example.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            TE.ColorSchemesPage
            {
                Layout.fillWidth: true
                Layout.preferredHeight: control.availableHeight
                currentTheme: codeEditor.document.theme
                backgroundColor: codeEditor.document.backgroundColor
                onCurrentThemeChanged: codeEditor.document.theme = currentTheme
                onColorsPicked: (backgroundColor, textColor) =>
                {
                    codeEditor.document.backgroundColor = backgroundColor
                    codeEditor.document.textColor = textColor
                }
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use ColorSchemesPage when an editor exposes appearance settings. This example changes only its code editor palette.")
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
        implicitHeight: editorApiLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: editorApiLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("DocumentHandler backend API")
                text2: qsTr("Use the document handler for file operations, search, formatting, and source metadata.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("DocumentHandler.fileUrl / text / modified / autoSave")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Load a local file, read or modify its text, inspect unsaved changes, and control automatic saving.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("DocumentHandler.saveAs(url)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Write the document and associate it with the chosen URL.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("DocumentHandler.find(query, forward) / replace(query, value) / replaceAll(query, value)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Implement search and replacement against the attached text document.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("DocumentHandler.goToLine(line) / toggleFold(line)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Navigate to a line or toggle a supported code fold.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("DocumentHandler.formatName / enableSyntaxHighlighting / theme")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Choose a syntax definition and a highlighting theme.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("TE.TextEditor")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Deprecated compatibility alias for SimpleTextEditor. New applications should choose SimpleTextEditor or CodeEditor explicitly.")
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

    FB.FileDialog
    {
        id: openPicker
        mode: FB.FileDialog.Open
        singleSelection: true
        onUrlsSelected: (urls) =>
        {
            if (urls.length)
            {
                codeEditor.fileUrl = urls[0]
                textViewer.fileUrl = urls[0]
            }
            close()
        }
    }
    FB.FileDialog
    {
        id: savePicker
        mode: FB.FileDialog.Save
        singleSelection: true
        onUrlsSelected: (urls) =>
        {
            if (urls.length)
                codeEditor.document.saveAs(urls[0])
            close()
        }
    }
}
