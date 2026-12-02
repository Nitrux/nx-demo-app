import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import org.mauikit.controls as Maui

Maui.ScrollColumn
{
    id: control
    readonly property alias browser: fileBrowser

    clip: true
    spacing: Maui.Style.space.big

    Maui.SectionHeader
    {
        Layout.fillWidth: true
        text1: qsTr("Views")
        text2: qsTr("Present collections as informative rows, visual grids, or a full file browser.")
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
        implicitHeight: componentsLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: componentsLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Maui.ListBrowser and Maui.ListBrowserDelegate")
                text2: qsTr("Make a collection scannable with a title and supporting detail for each item.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.ListBrowser
            {
                id: sampleList
                Layout.fillWidth: true
                clip: true
                autoSelectFirstItem: false
                model: ListModel
                {
                    ListElement { name: "Maui.ApplicationWindow"; detail: "Window and style loading" }
                    ListElement { name: "Maui.PageLayout"; detail: "MauiKit page and adaptive toolbars" }
                    ListElement { name: "Maui.ListBrowser"; detail: "MauiKit list and delegate" }
                }
                delegate: Maui.ListBrowserDelegate
                {
                    width: ListView.view.width
                    label1.text: model.name
                    label2.text: model.detail
                    isCurrentItem: ListView.isCurrentItem
                    onClicked: sampleList.currentIndex = index
                }
            }
            Label
            {
                Layout.fillWidth: true
                text: sampleList.currentIndex < 0 ? qsTr("Select a component to highlight its row.") : qsTr("Selected: %1").arg(sampleList.model.get(sampleList.currentIndex).name)
                wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use ListBrowser for collections where names and supporting text matter more than large previews.")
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
        implicitHeight: gridLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: gridLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Maui.GridBrowser and Maui.GridBrowserDelegate")
                text2: qsTr("Give recognizable items a visual presence and let the grid adapt to the available width.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.GridBrowser
            {
                id: sampleGrid
                Layout.fillWidth: true
                Layout.preferredHeight: contentHeight + topPadding + bottomPadding
                clip: true
                itemSize: Maui.Style.units.gridUnit * 7
                itemHeight: itemSize
                adaptContent: true
                model: [qsTr("Documents"), qsTr("Pictures"), qsTr("Music")]
                delegate: Maui.GridBrowserDelegate
                {
                    required property string modelData
                    required property int index
                    width: sampleGrid.cellWidth
                    height: sampleGrid.cellHeight
                    iconSource: ["folder-documents", "folder-pictures", "folder-music"][index]
                    label1.text: modelData
                    isCurrentItem: sampleGrid.currentIndex === index
                    onClicked: sampleGrid.currentIndex = index
                }
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use GridBrowser for collections recognized by icons or artwork. Select an item and resize the window to compare the grid with the list above.")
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
        implicitHeight: browserLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: browserLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("FB.FileBrowser")
                text2: qsTr("Provide real folder navigation with existing list and grid views, hidden-file filtering, and file activation.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            FileBrowsingPage
            {
                id: fileBrowser
                Layout.fillWidth: true
                Layout.preferredHeight: control.availableHeight
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use FileBrowser when the task is navigating files rather than displaying an application-owned collection. This embedded preview is display-only; navigation and file operations are disabled.")
                label2.wrapMode: Text.Wrap
            }
        }
    }
}
