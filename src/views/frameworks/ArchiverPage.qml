import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import org.mauikit.controls as Maui
import org.mauikit.filebrowsing as FB
import org.mauikit.archiver as Arc

Maui.ScrollColumn
{
    id: control
    property string archiveUrl: ""
    property string feedback: ""
    readonly property list<Action> showcaseActions: [openArchiveAction]

    Action
    {
        id: openArchiveAction
        text: qsTr("Open archive")
        icon.name: "document-open"
        enabled: true
        onTriggered: archivePicker.open()
    }

    clip: true
    spacing: Maui.Style.space.big

    Maui.SectionHeader
    {
        Layout.fillWidth: true
        text1: qsTr("MauiKit Archiver")
        text2: qsTr("Browse archives and reuse the framework dialogs for compression and extraction.")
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
        implicitHeight: archiveLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: archiveLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Arc.ArchivePage")
                text2: qsTr("Explore an archive using the framework model and its navigation controls.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Button { action: openArchiveAction }
            Label { Layout.fillWidth: true; text: control.archiveUrl.length ? control.archiveUrl : qsTr("Choose a local archive."); wrapMode: Text.Wrap }
            Loader
            {
                Layout.fillWidth: true
                Layout.preferredHeight: active ? control.availableHeight : 0
                active: control.archiveUrl.length > 0
                sourceComponent: Arc.ArchivePage { url: control.archiveUrl }
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use ArchivePage for archive navigation. Its native insert and extraction operations act on the selected archive.")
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
        implicitHeight: archiveDialogsLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: archiveDialogsLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Arc.NewArchiveDialog and Arc.ExtractDialog")
                text2: qsTr("Let users choose a destination and compression options before starting an archive operation.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Create archive")
                label2.text: qsTr("Choose input files, then select the destination and compression options.")
                label2.wrapMode: Text.Wrap
                Button { text: qsTr("Choose files to compress"); onClicked: sourcePicker.open() }
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Extract archive")
                label2.text: qsTr("Open an archive first, then choose where its contents should be extracted.")
                label2.wrapMode: Text.Wrap
                Button { text: qsTr("Extract…"); enabled: control.archiveUrl.length > 0; onClicked: extractDialog.open() }
            }
            Label { Layout.fillWidth: true; text: control.feedback; wrapMode: Text.Wrap }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("The dialogs validate destinations and options. Create and Extract write files only when their final action is triggered.")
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
        implicitHeight: archiveApiLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: archiveApiLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Archive backend")
                text2: qsTr("Use these types when an application supplies its own archive interface.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("StaticArchive.isSupported(url)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Check whether an archive format is supported.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("CompressedFile.open() / close()")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Open or close the archive assigned to url.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("CompressedFile.openDir(path) / goUp() / goToRoot()")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Navigate the archive model.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("CompressedFile.extract(where, directory)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Extract the current archive into a destination folder.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Compressor.compressWithOptions(files, where, fileName, algorithm, level, password)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Create an archive with explicit compression and encryption options.")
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
        id: archivePicker
        mode: FB.FileDialog.Open
        singleSelection: true
        onUrlsSelected: (urls) =>
        {
            if (!urls.length)
                return
            if (Arc.StaticArchive.isSupported(urls[0]))
        {
            control.archiveUrl = String(urls[0])
            control.feedback = ""
        }
        else
            control.feedback = qsTr("The selected archive format is not supported.")
            close()
        }
    }

    FB.FileDialog
    {
        id: sourcePicker
        mode: FB.FileDialog.Open
        singleSelection: false
        onUrlsSelected: (urls) =>
        {
            if (!urls.length)
                return
            createDialog.urls = urls
            createDialog.open()
            close()
        }
    }

    Arc.NewArchiveDialog
    {
        id: createDialog
        onDone: (files, path, name, type) => compress()
    }
    Arc.ExtractDialog { id: extractDialog; fileUrl: control.archiveUrl; destination: FB.FM.homePath() }
}
