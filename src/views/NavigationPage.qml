import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import org.mauikit.controls as Maui

Maui.ScrollColumn
{
    clip: true
    spacing: Maui.Style.space.big

    Maui.SectionHeader
    {
        Layout.fillWidth: true
        text1: qsTr("Navigation")
        text2: qsTr("Help users move between related content while keeping their place.")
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
        implicitHeight: tabsLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: tabsLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Maui.TabBar and Maui.TabButton")
                text2: qsTr("Expose related sections together and make the active section easy to identify.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.TabBar
            {
                id: exampleTabs
                Layout.fillWidth: true
                showNewTabButton: false
                onNewTabFocused: (index) => currentIndex = index
                Maui.TabButton { text: qsTr("Overview"); closeButtonVisible: false }
                Maui.TabButton { text: qsTr("Details"); closeButtonVisible: false }
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                visible: exampleTabs.currentIndex === 0
                label1.text: qsTr("Overview")
                label2.text: qsTr("This section stays separate from the details. Change the switch, then return to find its state preserved.")
                label2.wrapMode: Text.Wrap
                Switch { text: qsTr("Show summary"); checked: true }
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                visible: exampleTabs.currentIndex === 1
                label1.text: qsTr("Details")
                label2.text: qsTr("Enter a note here. Switching tabs keeps the note intact.")
                label2.wrapMode: Text.Wrap
                Maui.TextField { Layout.fillWidth: true; placeholderText: qsTr("Add a note") }
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use tabs for peer sections that belong to the same task. Use the sidebar for the broader application categories.")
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
        implicitHeight: sidebarLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: sidebarLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Maui.SideBarView")
                text2: qsTr("Keep primary destinations accessible and let the sidebar adapt to the window.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Try the application sidebar")
                label2.text: qsTr("Use the toolbar toggle to hide or show the category index. Resize the window to see its collapsible behavior.")
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use SideBarView for persistent top-level navigation. This application is the working example: each category preserves its controls when you leave it.")
                label2.wrapMode: Text.Wrap
            }
        }
    }
}
