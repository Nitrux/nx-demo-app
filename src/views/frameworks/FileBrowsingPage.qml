import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import org.mauikit.controls as Maui
import org.mauikit.filebrowsing as FB


Maui.ScrollColumn
{
    id: control
    property var selectedUrls: []
    property string selectedPath: FB.FM.homePath()
    property string feedback: ""
    readonly property list<Action> showcaseActions: [selectFilesAction]

    Action
    {
        id: selectFilesAction
        text: qsTr("Select files")
        icon.name: "document-open"
        enabled: true
        onTriggered: filesPicker.open()
    }

    clip: true
    spacing: Maui.Style.space.big

    Maui.SectionHeader
    {
        Layout.fillWidth: true
        text1: qsTr("MauiKit FileBrowsing")
        text2: qsTr("Select files, inspect places, and compose file-oriented interfaces from the framework controls.")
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
        implicitHeight: fileDialogsLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: fileDialogsLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("FB.FileDialog and FB.FileListingDialog")
                text2: qsTr("Select local files and present the resulting set in a reusable listing dialog.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Button { action: selectFilesAction }
            Label { Layout.fillWidth: true; text: control.selectedUrls.length ? control.selectedUrls.join("
            ") : qsTr("Choose files to populate the listing."); wrapMode: Text.Wrap }
            Button { text: qsTr("Show selected files"); enabled: control.selectedUrls.length > 0; onClicked: listingDialog.open() }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("The picker selects URLs; it does not open files externally. FileListingDialog can remove entries from this demo selection.")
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
        implicitHeight: placesLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: placesLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("FB.PlacesSideBar")
                text2: qsTr("Navigate grouped bookmarks, remote locations, and devices using the framework sidebar.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            FB.PlacesSideBar
            {
                active: true
                enabled: false
                Layout.fillWidth: true
                Layout.preferredHeight: control.availableHeight
                quickPlacesEnabled: false
                mountRemovableOnClick: false
                currentPath: control.selectedPath
                onPlaceClicked: (path, mouse) => control.selectedPath = path
                onDevicePathUnavailable: (fallbackPath) => control.selectedPath = fallbackPath
                onOperationError: (message) => control.feedback = message
            }
            Label { Layout.fillWidth: true; text: control.selectedPath; wrapMode: Text.Wrap }
            Label { Layout.fillWidth: true; text: control.feedback; wrapMode: Text.Wrap }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use PlacesSideBar for location selection and native mount/unmount controls. This display-only preview does not navigate, mount, or unmount devices and does not add Quick Places.")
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
        implicitHeight: networkLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: networkLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("FB.NetworkServerDelegate")
                text2: qsTr("Represent a remote server as a recognizable item in a connection browser.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            FB.NetworkServerDelegate
            {
                Layout.fillWidth: true
                Layout.preferredHeight: Maui.Style.iconSizes.big + Maui.Style.rowHeight * 2 + Maui.Style.contentMargins * 2
                serverAddress: "files.example.org"
                serverProtocol: "sftp"
                onClicked: control.feedback = qsTr("Selected example server; no connection was made.")
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use NetworkServerDelegate with an application-owned server model. Activating this example only updates its selection message.")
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
        implicitHeight: fileControlsLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: fileControlsLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Other file controls")
                text2: qsTr("The core Views category already contains a display-only FileBrowser example.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("FileBrowser")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Navigate real folders, switch list/grid views, and control hidden-file filtering in the Views category.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("PlacesListBrowser / TagsBar / TagsDialog / NewTagDialog")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Build place and tag navigation; tag editing affects the tagging store.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("OpenWithDialog / FavButton")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Choose an application or expose a file favorite action.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("FileOperationIndicator / FileOperationDialog")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Present progress and state for operations driven by FileOperation.")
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

    Rectangle
    {
        Layout.fillWidth: true
        color: Maui.Theme.alternateBackgroundColor
        radius: Maui.Style.radiusV
        border.color: Maui.Theme.backgroundColor
        border.width: 1
        implicitHeight: filesApiLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: filesApiLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("File backend")
                text2: qsTr("Use the framework models and helpers when supplying your own file interface.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("FM.homePath() / FM.getFileInfo(url) / FM.fileExists(url)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Resolve the home folder or inspect a local file.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("FMList / PlacesList")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Provide folder contents and grouped locations to a Maui.BaseModel.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("FileOperation / Tagging / TagsListModel")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Manage file operations and tagging independently of the visual controls.")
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
        id: filesPicker
        mode: FB.FileDialog.Open
        singleSelection: false
        onUrlsSelected: (urls) =>
        {
            if (!urls.length)
                return
            control.selectedUrls = urls
            listingDialog.urls = urls
            close()
        }
    }

    FB.FileListingDialog { id: listingDialog; title: qsTr("Selected files"); onUrlsChanged: control.selectedUrls = urls }
}
