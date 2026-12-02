import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import org.mauikit.controls as Maui
import org.mauikit.filebrowsing as FB
import org.mauikit.documents as Docs

Maui.ScrollColumn
{
    id: control
    property string documentPath: ""
    readonly property list<Action> showcaseActions: [openDocumentAction]

    Action
    {
        id: openDocumentAction
        text: qsTr("Open document")
        icon.name: "document-open"
        enabled: true
        onTriggered: documentPicker.open()
    }

    clip: true
    spacing: Maui.Style.space.big

    Maui.SectionHeader
    {
        Layout.fillWidth: true
        text1: qsTr("MauiKit Documents")
        text2: qsTr("Read PDF documents and CBZ comics with the framework viewers.")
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
        implicitHeight: documentViewerLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: documentViewerLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Docs.PDFViewer and Docs.ComicViewer")
                text2: qsTr("Open a local document and explore the native navigation and reading controls.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Document format")
                label2.text: qsTr("Choose a format, then open a matching local file.")
                label2.wrapMode: Text.Wrap
                ComboBox { id: documentFormat; model: [qsTr("PDF"), qsTr("CBZ comic")]; onActivated: control.documentPath = "" }
                Button { action: openDocumentAction }
            }
            Label { Layout.fillWidth: true; text: control.documentPath.length ? control.documentPath : qsTr("No document selected."); wrapMode: Text.Wrap }
            Loader
            {
                Layout.fillWidth: true
                Layout.preferredHeight: active ? control.availableHeight : 0
                active: control.documentPath.length > 0
                sourceComponent: documentFormat.currentIndex === 0 ? pdfComponent : comicComponent
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use PDFViewer for paginated text and search. Use ComicViewer for image-based comics and one- or two-page spreads. Native editing actions can save changes to the selected document.")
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
        implicitHeight: documentsApiLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: documentsApiLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Document backend and viewer API")
                text2: qsTr("The document model and viewer expose reading, navigation, and editing operations.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("PDFViewer.open(path) / nextPage() / previousPage() / goTo(destination)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Load a PDF and navigate its pages; goTo expects a destination map with a page field.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("PDFViewer.search(text) / clearSelection() / copySelection()")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Search the PDF or work with selected text.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Document.search(page, text, caseSensitivity) / getText(rect, pageSize, page)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Query text through the PDF backend without using the viewer.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Document.setFormFieldValue(page, id, value) / saveChangesAs(outputPath)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Modify supported form fields and save to a selected output.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("ArchiveBookModel / BookListModel / FolderBookModel")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Supply comic and book content to application-owned views.")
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
        id: documentPicker
        browser.settings.filters: documentFormat.currentIndex === 0 ? ["*.pdf"] : ["*.cbz"]
        mode: FB.FileDialog.Open
        singleSelection: true
        onUrlsSelected: (urls) =>
        {
            if (!urls.length)
                return
            control.documentPath = String(urls[0])
            close()
        }
    }

    Component { id: pdfComponent; Docs.PDFViewer { path: control.documentPath } }
    Component { id: comicComponent; Docs.ComicViewer { path: decodeURIComponent(control.documentPath.replace("file://", "")) } }
}
