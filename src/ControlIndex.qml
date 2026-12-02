import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import org.mauikit.controls as Maui

Pane
{
    id: control
    required property list<Action> actions
    required property list<Action> frameworkActions
    property int currentIndex: 0
    signal categorySelected()

    padding: 0
    focus: false
    clip: true
    Maui.Theme.colorSet: Maui.Theme.Window
    Maui.Theme.inherit: false

    background: Rectangle
    {
        color: Maui.Theme.alternateBackgroundColor
        radius: Maui.Style.radiusV
        border.color: Maui.Theme.backgroundColor
        border.width: 1
    }

    contentItem: Maui.ScrollColumn
    {
        clip: true
        spacing: Maui.Style.space.small

        Maui.SectionHeader
        {
            Layout.fillWidth: true
            text1: qsTr("MauiKit Core")
            label1.font.weight: Font.Bold
            label1.font.pixelSize: 14
            label2.visible: false
        }

        Repeater
        {
            model: control.actions
            delegate: Maui.ListDelegate
            {
                required property var modelData
                Layout.fillWidth: true
                label: modelData.text
                iconName: modelData.icon.name
                iconSize: Maui.Style.iconSizes.small
                labelVisible: true
                iconVisible: true
                isCurrentItem: modelData.checked
                onClicked:
                {
                    modelData.trigger()
                    control.categorySelected()
                }
            }
        }

        Maui.SectionHeader
        {
            Layout.fillWidth: true
            text1: qsTr("MauiKit Frameworks")
            label1.font.weight: Font.Bold
            label1.font.pixelSize: 14
            label2.visible: false
        }

        Repeater
        {
            model: control.frameworkActions
            delegate: Maui.ListDelegate
            {
                required property var modelData
                Layout.fillWidth: true
                label: modelData.text
                iconName: modelData.icon.name
                iconSize: Maui.Style.iconSizes.small
                labelVisible: true
                iconVisible: true
                isCurrentItem: modelData.checked
                onClicked:
                {
                    modelData.trigger()
                    control.categorySelected()
                }
            }
        }
    }
}
