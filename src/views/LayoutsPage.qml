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
        text1: qsTr("Layout and presentation")
        text2: qsTr("Give related content a clear hierarchy and let controls respond to the available space.")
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
        implicitHeight: flexDemoContainer.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: flexDemoContainer
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Maui.FlexSectionItem")
                text2: qsTr("Pair a setting with its explanation and control. The row adapts as space becomes constrained.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Preview width")
                label2.text: qsTr("Reduce the available space to see the example row wrap.")
                label2.wrapMode: Text.Wrap
                Slider { id: previewWidth; Layout.fillWidth: true; from: 40; to: 100; value: 100 }
            }
            ColumnLayout
            {
                Layout.preferredWidth: flexDemoContainer.width * previewWidth.value / 100
                Layout.alignment: Qt.AlignHCenter
                Maui.FlexSectionItem
                {
                    id: responsiveRow
                    Layout.fillWidth: true
                    flat: false
                    label1.text: qsTr("Collection order")
                    label2.text: qsTr("Choose how items in this example are ordered.")
                    label2.wrapMode: Text.Wrap
                    ComboBox { Layout.fillWidth: !responsiveRow.wide; model: [qsTr("Name"), qsTr("Date"), qsTr("Size")] }
                }
            }
            Label
            {
                Layout.fillWidth: true
                text: responsiveRow.wide ? qsTr("The label and control share a row.") : qsTr("The control has wrapped below its label.")
                wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use FlexSectionItem when a description and its control must work across narrow and wide layouts. Let its native wide state choose the arrangement.")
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
        implicitHeight: sectionDemoLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: sectionDemoLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Maui.SectionHeader")
                text2: qsTr("Introduce a group with a clear title and a concise explanation.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            CheckBox { id: showDescription; text: qsTr("Show supporting description"); checked: true }
            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Collection")
                text2: qsTr("Keep related content together and explain the purpose of this group.")
                label2.visible: showDescription.checked
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use SectionHeader for a page or logical group. Use ordinary row titles for individual fields. The surrounding cards follow Maui Settings colors, radius, and spacing.")
                label2.wrapMode: Text.Wrap
            }
        }
    }
}
