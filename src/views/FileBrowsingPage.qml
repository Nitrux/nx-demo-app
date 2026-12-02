import QtQuick
import QtQuick.Controls

import org.mauikit.controls as Maui
import org.mauikit.filebrowsing as FB

FB.FileBrowser
{
    id: fileBrowser
    enabled: false
    readOnly: true

    readonly property alias goUpAction: upAction
    readonly property alias hiddenFilesAction: hiddenAction
    readonly property alias gridViewAction: gridAction
    readonly property alias listViewAction: listAction

    ActionGroup { id: viewActions }

    Action
    {
        id: upAction
        text: qsTr("Up")
        icon.name: "go-up"
    }

    Action
    {
        id: hiddenAction
        text: qsTr("Show hidden files")
        icon.name: "view-hidden"
        checkable: true
        checked: fileBrowser.settings.showHiddenFiles
    }

    Action
    {
        id: gridAction
        ActionGroup.group: viewActions
        text: qsTr("Grid view")
        icon.name: "view-list-icons"
        checkable: true
        checked: fileBrowser.settings.viewType === FB.FMList.GRID_VIEW
    }

    Action
    {
        id: listAction
        ActionGroup.group: viewActions
        text: qsTr("List view")
        icon.name: "view-list-details"
        checkable: true
        checked: fileBrowser.settings.viewType === FB.FMList.LIST_VIEW
    }

    currentPath: FB.FM.homePath()
}
