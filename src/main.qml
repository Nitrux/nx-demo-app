import QtQuick
import QtQuick.Controls
import QtCore

import org.mauikit.controls as Maui
import "views"

Maui.ApplicationWindow
{
    id: root

    title: qsTr("MauiKit Demo")
    color: "transparent"
    background: null
    visible: true
    width: Maui.Style.units.gridUnit * 48
    height: Maui.Style.units.gridUnit * 34
    minimumWidth: Maui.Style.units.gridUnit * 32
    minimumHeight: Maui.Style.units.gridUnit * 24

    Settings
    {
        id: settings
        property bool sidebarVisible: true
    }

    readonly property list<Action> categoryActions: [controlsAction, actionsAction, navigationAction, viewsAction, layoutsAction, dialogsAction]

    readonly property list<Action> frameworkActions: [accountsFrameworkAction, archiverFrameworkAction, audioFrameworkAction, calendarFrameworkAction, documentsFrameworkAction, fileBrowsingFrameworkAction, imageToolsFrameworkAction, terminalFrameworkAction, textEditorFrameworkAction]
    readonly property list<Action> navigationActions: [controlsAction, actionsAction, navigationAction, viewsAction, layoutsAction, dialogsAction, accountsFrameworkAction, archiverFrameworkAction, audioFrameworkAction, calendarFrameworkAction, documentsFrameworkAction, fileBrowsingFrameworkAction, imageToolsFrameworkAction, terminalFrameworkAction, textEditorFrameworkAction]
    readonly property var currentFrameworkPage: sections.currentIndex >= 6 && frameworkPages.itemAt(sections.currentIndex - 6)
        ? frameworkPages.itemAt(sections.currentIndex - 6).item : null

    ActionGroup { id: sectionActions }

    Action
    {
        id: controlsAction
        ActionGroup.group: sectionActions
        text: qsTr("Input")
        icon.name: "preferences-other"
        checkable: true
        checked: sections.currentIndex === 0
        onTriggered: sections.currentIndex = 0
    }

    Action
    {
        id: actionsAction
        ActionGroup.group: sectionActions
        text: qsTr("Actions")
        icon.name: "dialog-information"
        checkable: true
        checked: sections.currentIndex === 1
        onTriggered: sections.currentIndex = 1
    }

    Action
    {
        id: viewsAction
        ActionGroup.group: sectionActions
        text: qsTr("Views")
        icon.name: "view-list-details"
        checkable: true
        checked: sections.currentIndex === 3
        onTriggered: sections.currentIndex = 3
    }

    Action
    {
        id: navigationAction
        ActionGroup.group: sectionActions
        text: qsTr("Navigation")
        icon.name: "go-jump"
        checkable: true
        checked: sections.currentIndex === 2
        onTriggered: sections.currentIndex = 2
    }

    Action
    {
        id: layoutsAction
        ActionGroup.group: sectionActions
        text: qsTr("Layout and presentation")
        icon.name: "view-split-left-right"
        checkable: true
        checked: sections.currentIndex === 4
        onTriggered: sections.currentIndex = 4
    }

    Action
    {
        id: dialogsAction
        ActionGroup.group: sectionActions
        text: qsTr("Dialogs and feedback")
        icon.name: "dialog-information"
        checkable: true
        checked: sections.currentIndex === 5
        onTriggered: sections.currentIndex = 5
    }

    Action
    {
        id: accountsFrameworkAction
        ActionGroup.group: sectionActions
        property url pageSource: "views/frameworks/AccountsPage.qml"
        text: qsTr("Accounts")
        icon.name: "im-user"
        checkable: true
        checked: sections.currentIndex === 6
        onTriggered: sections.currentIndex = 6
    }

    Action
    {
        id: archiverFrameworkAction
        ActionGroup.group: sectionActions
        property url pageSource: "views/frameworks/ArchiverPage.qml"
        text: qsTr("Archiver")
        icon.name: "package-x-generic"
        checkable: true
        checked: sections.currentIndex === 7
        onTriggered: sections.currentIndex = 7
    }

    Action
    {
        id: audioFrameworkAction
        ActionGroup.group: sectionActions
        property url pageSource: "views/frameworks/AudioPage.qml"
        text: qsTr("Audio")
        icon.name: "audio-x-generic"
        checkable: true
        checked: sections.currentIndex === 8
        onTriggered: sections.currentIndex = 8
    }

    Action
    {
        id: calendarFrameworkAction
        ActionGroup.group: sectionActions
        property url pageSource: "views/frameworks/CalendarPage.qml"
        text: qsTr("Calendar")
        icon.name: "view-calendar"
        checkable: true
        checked: sections.currentIndex === 9
        onTriggered: sections.currentIndex = 9
    }

    Action
    {
        id: documentsFrameworkAction
        ActionGroup.group: sectionActions
        property url pageSource: "views/frameworks/DocumentsPage.qml"
        text: qsTr("Documents")
        icon.name: "application-pdf"
        checkable: true
        checked: sections.currentIndex === 10
        onTriggered: sections.currentIndex = 10
    }

    Action
    {
        id: fileBrowsingFrameworkAction
        ActionGroup.group: sectionActions
        property url pageSource: "views/frameworks/FileBrowsingPage.qml"
        text: qsTr("FileBrowsing")
        icon.name: "folder"
        checkable: true
        checked: sections.currentIndex === 11
        onTriggered: sections.currentIndex = 11
    }

    Action
    {
        id: imageToolsFrameworkAction
        ActionGroup.group: sectionActions
        property url pageSource: "views/frameworks/ImageToolsPage.qml"
        text: qsTr("ImageTools")
        icon.name: "image-x-generic"
        checkable: true
        checked: sections.currentIndex === 12
        onTriggered: sections.currentIndex = 12
    }

    Action
    {
        id: terminalFrameworkAction
        ActionGroup.group: sectionActions
        property url pageSource: "views/frameworks/TerminalPage.qml"
        text: qsTr("Terminal")
        icon.name: "utilities-terminal"
        checkable: true
        checked: sections.currentIndex === 13
        onTriggered: sections.currentIndex = 13
    }

    Action
    {
        id: textEditorFrameworkAction
        ActionGroup.group: sectionActions
        property url pageSource: "views/frameworks/TextEditorPage.qml"
        text: qsTr("TextEditor")
        icon.name: "accessories-text-editor"
        checkable: true
        checked: sections.currentIndex === 14
        onTriggered: sections.currentIndex = 14
    }

    Maui.WindowBlur
    {
        view: root
        geometry: Qt.rect(0, 0, root.width, root.height)
        windowRadius: Maui.Style.radiusV
        enabled: true
    }

    Rectangle
    {
        anchors.fill: parent
        color: Maui.Theme.backgroundColor
        opacity: 0.76
        radius: Maui.Style.radiusV
    }

    Maui.SideBarView
    {
        id: sideBarView
        anchors.fill: parent
        background: null
        Maui.Theme.colorSet: Maui.Theme.Window
        sideBar.preferredWidth: Maui.Style.units.gridUnit * 12
        sideBar.minimumWidth: Maui.Style.units.gridUnit * 12
        sideBar.animationDuration: Maui.Style.units.longDuration
        sideBar.autoShow: settings.sidebarVisible
        sideBar.floats: sideBar.collapsed
        sideBar.autoHide: true

        sideBarContent: Item
        {
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            anchors.rightMargin: 0

            ControlIndex
            {
                anchors.fill: parent
                actions: root.categoryActions
                frameworkActions: root.frameworkActions
                currentIndex: sections.currentIndex
                onCategorySelected:
                {
                    if (sideBarView.sideBar.collapsed)
                        sideBarView.sideBar.close()
                }
            }
        }

        Maui.PageLayout
        {
            anchors.fill: parent
            clip: true
            background: null
            title: root.navigationActions[sections.currentIndex].text
            split: false
            splitIn: ToolBar.Header
            altHeader: Maui.Handy.isMobile
            Maui.Controls.showCSD: true
            Maui.Theme.colorSet: Maui.Theme.View

            headBar.visible: true
            headBar.forceCenterMiddleContent: false
            headBar.preferredHeight: Maui.Style.rowHeightAlt
            headBar.topPadding: Maui.Style.defaultPadding
            headBar.bottomPadding: Maui.Style.defaultPadding
            headerMargins: Maui.Handy.isMobile ? 0 : Maui.Style.contentMargins
            footerMargins: headerMargins
            footBar.preferredHeight: Maui.Style.rowHeightAlt
            footBar.topPadding: Maui.Style.defaultPadding
            footBar.bottomPadding: Maui.Style.defaultPadding

            headBar.leftContent: [
                ToolButton
                {
                    icon.name: sideBarView.sideBar.visible ? "sidebar-collapse" : "sidebar-expand"
                    display: ToolButton.IconOnly
                    checked: sideBarView.sideBar.visible
                    text: qsTr("Toggle sidebar")
                    ToolTip.text: text
                    ToolTip.delay: Maui.Style.units.longDuration
                    ToolTip.visible: hovered
                    onClicked:
                    {
                        settings.sidebarVisible = !sideBarView.sideBar.visible
                        if (settings.sidebarVisible)
                            sideBarView.sideBar.open()
                        else
                            sideBarView.sideBar.close()
                    }
                },

                ToolSeparator
                {
                    topPadding: Maui.Style.space.small + Maui.Style.space.tiny
                    bottomPadding: Maui.Style.space.small + Maui.Style.space.tiny
                },

                Maui.ToolActions
                {
                    autoExclusive: false
                    checkable: false
                    display: ToolButton.IconOnly
                    enabled: false

                    Action
                    {
                        text: qsTr("Back")
                        icon.name: "go-previous"
                    }

                    Action
                    {
                        text: qsTr("Forward")
                        icon.name: "go-next"
                    }

                    Action
                    {
                        text: qsTr("Up")
                        icon.name: "go-up"
                    }
                }
            ]

            headBar.middleContent: Item { implicitWidth: 0; implicitHeight: 0 }

            headBar.rightContent: [
                ToolSeparator
                {
                    topPadding: Maui.Style.space.small + Maui.Style.space.tiny
                    bottomPadding: Maui.Style.space.small + Maui.Style.space.tiny
                },

                Maui.ToolButtonMenu
                {
                    icon.name: "overflow-menu"
                    MenuItem { action: dialogsPage.openDialogAction }
                    MenuItem { action: actionsPage.updateStatusAction }
                    MenuItem
                    {
                        text: qsTr("About")
                        icon.name: "documentinfo"
                        onTriggered: Maui.App.aboutDialog()
                    }
                }
            ]

            Item
            {
                id: content
                anchors.fill: parent

                Item
                {
                    id: sections
                    anchors.fill: parent
                    property int currentIndex: 0

                    InputControlsPage
                    {
                        id: inputControlsPage
                        anchors.fill: parent
                        visible: sections.currentIndex === 0
                    }

                    ActionsPage
                    {
                        id: actionsPage
                        anchors.fill: parent
                        visible: sections.currentIndex === 1
                    }

                    ViewsPage
                    {
                        id: viewsPage
                        anchors.fill: parent
                        visible: sections.currentIndex === 3
                    }

                    NavigationPage
                    {
                        anchors.fill: parent
                        visible: sections.currentIndex === 2
                    }

                    LayoutsPage
                    {
                        anchors.fill: parent
                        visible: sections.currentIndex === 4
                    }

                    DialogsPage
                    {
                        id: dialogsPage
                        anchors.fill: parent
                        visible: sections.currentIndex === 5
                    }

                    Repeater
                    {
                        id: frameworkPages
                        model: root.frameworkActions
                        delegate: Loader
                        {
                            required property var modelData
                            required property int index
                            anchors.fill: parent
                            active: sections.currentIndex === index + 6 || item !== null
                            visible: sections.currentIndex === index + 6
                            source: active ? modelData.pageSource : ""
                        }
                    }
                }

                FloatingActions
                {
                    dragTarget: content
                    actions: root.categoryActions
                }
            }
        }
    }
}
