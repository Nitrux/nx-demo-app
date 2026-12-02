import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import org.mauikit.controls as Maui
import org.mauikit.filebrowsing as FB
import org.mauikit.imagetools as IT

Maui.ScrollColumn
{
    id: control
    property string imageUrl: ""
    readonly property list<Action> showcaseActions: [openImageAction]

    Action
    {
        id: openImageAction
        text: qsTr("Choose image")
        icon.name: "document-open"
        enabled: true
        onTriggered: imagePicker.open()
    }

    clip: true
    spacing: Maui.Style.space.big

    Maui.SectionHeader
    {
        Layout.fillWidth: true
        text1: qsTr("MauiKit ImageTools")
        text2: qsTr("View images, inspect metadata, and try the framework editor and OCR surface.")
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
        implicitHeight: imageViewerLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: imageViewerLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("IT.ImageViewer and IT.ImageInfoDialog")
                text2: qsTr("Inspect a local image and open its metadata dialog.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Button { action: openImageAction }
            Label { Layout.fillWidth: true; text: control.imageUrl.length ? control.imageUrl : qsTr("Choose a local image to begin."); wrapMode: Text.Wrap }
            IT.ImageViewer { Layout.fillWidth: true; Layout.preferredHeight: control.availableHeight; source: control.imageUrl }
            Button { text: qsTr("Image information"); enabled: control.imageUrl.length > 0; onClicked: infoDialog.open() }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use ImageViewer for image navigation and ImageInfoDialog for metadata. Editing tags or GPS data in the native dialog writes to the selected image.")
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
        implicitHeight: imageEditorLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: imageEditorLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Editor.ImageEditor and IT.OCRPage")
                text2: qsTr("Load the selected image into the framework editing or text-recognition control.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Image tool")
                label2.text: qsTr("Choose a tool after selecting an image. Save in the editor writes changes to that image.")
                label2.wrapMode: Text.Wrap
                ComboBox { id: imageTool; model: [qsTr("Viewer only"), qsTr("Image editor"), qsTr("OCR page")] }
            }
            Loader
            {
                id: imageToolLoader
                Layout.fillWidth: true
                Layout.preferredHeight: active ? control.availableHeight : 0
                active: control.imageUrl.length > 0 && imageTool.currentIndex > 0
                source: !active ? "" : imageTool.currentIndex === 1 ? "ImageEditorPreview.qml" : "OCRPreview.qml"
                onLoaded: item.imageUrl = Qt.binding(() => control.imageUrl)
            }
            Connections
            {
                target: imageToolLoader.item
                ignoreUnknownSignals: true
                function onCanceled() { imageTool.currentIndex = 0 }
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                visible: imageToolLoader.status === Loader.Error
                iconSource: "emblem-error"
                label1.text: qsTr("Image tool unavailable")
                label2.text: qsTr("The selected control could not be loaded from the installed ImageTools build.")
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("The editor and OCR controls depend on their installed framework plugins. They are loaded only when selected; recognition and file saving use the native controls.")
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
        implicitHeight: imageApiLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: imageApiLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Image backend")
                text2: qsTr("Read metadata or extract text without embedding a full editing surface.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("PicInfoModel.url / pixelSize / fileName / exifComment")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Select an image and inspect its dimensions and metadata.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("PicInfoModel.editTag(tag, value) / removeTag(tag)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Write or remove an image metadata tag.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("PicInfoModel.setGpsData(latitude, longitude, altitude) / setComment(comment)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Write GPS metadata or an image comment.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("OCR.filePath / area / autoRead / getText()")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Choose an image or region and extract recognized text.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("OCR.confidenceThreshold / whiteList / blackList")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Control which recognition results are accepted.")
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
        id: imagePicker
        browser.settings.filters: ["*.png", "*.jpg", "*.jpeg", "*.webp", "*.tif", "*.tiff", "*.bmp", "*.svg"]
        mode: FB.FileDialog.Open
        singleSelection: true
        onUrlsSelected: (urls) =>
        {
            if (!urls.length)
                return
            control.imageUrl = String(urls[0])
            close()
        }
    }

    IT.ImageInfoDialog { id: infoDialog; url: control.imageUrl }
}
