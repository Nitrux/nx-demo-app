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
        text1: qsTr("Input")
        text2: qsTr("Collect text, choices, and values with controls that explain what the user can enter.")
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
        implicitHeight: controlsLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: controlsLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Maui.TextField")
                text2: qsTr("Give text entry a clear purpose, with placeholders and a built-in clear affordance.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Text field")
                label2.text: qsTr("Enter a name for this example.")
                label2.wrapMode: Text.Wrap
                Maui.TextField
                {
                    Layout.fillWidth: true
                    placeholderText: qsTr("Type something")
                }
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Password variant")
                label2.text: qsTr("Mask private input until the user chooses to reveal it.")
                label2.wrapMode: Text.Wrap
                Maui.TextField
                {
                    Layout.fillWidth: true
                    placeholderText: qsTr("Enter a sample password")
                    echoMode: revealPassword.checked ? TextInput.Normal : TextInput.Password
                    inputMethodHints: Qt.ImhSensitiveData | Qt.ImhNoPredictiveText
                }
            }
            CheckBox { id: revealPassword; text: qsTr("Show sample password") }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use TextField for short, editable values. Choose password masking for secrets and explain the expected input.")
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
        implicitHeight: searchLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: searchLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Maui.SearchField")
                text2: qsTr("Help users narrow a collection as they type, with the same editing affordances as TextField.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.SearchField
            {
                id: searchField
                Layout.fillWidth: true
                placeholderText: qsTr("Find a control")
            }
            Repeater
            {
                model: ["TextField", "SearchField", "ComboBox", "Slider", "CheckBox", "Switch"].filter(name => name.toLowerCase().includes(searchField.text.toLowerCase()))
                delegate: Label
                {
                    required property string modelData
                    Layout.fillWidth: true
                    text: modelData
                    wrapMode: Text.Wrap
                }
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use SearchField when the input filters or searches content. Type a control name, then clear the field to restore the collection.")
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
        implicitHeight: choicesLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: choicesLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("ComboBox and RadioButton")
                text2: qsTr("Make a finite set of choices understandable, either in a compact menu or as visible alternatives.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Selection")
                label2.text: qsTr("Open the menu to choose one option.")
                label2.wrapMode: Text.Wrap
                ComboBox
                {
                    Layout.fillWidth: true
                    model: [qsTr("First option"), qsTr("Second option"), qsTr("Third option")]
                }
            }
            ButtonGroup { id: choiceGroup }
            RadioButton { text: qsTr("Use the current selection"); checked: true; ButtonGroup.group: choiceGroup }
            RadioButton { text: qsTr("Ask each time"); ButtonGroup.group: choiceGroup }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use ComboBox when space is limited. Use exclusive radio buttons when a small set of alternatives should stay visible.")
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
        implicitHeight: valuesLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: valuesLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Slider and SpinBox")
                text2: qsTr("Let users explore a range or enter a precise numeric value.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Value")
                label2.text: qsTr("Slider value: %1").arg(Math.round(valueSlider.value))
                label2.wrapMode: Text.Wrap
                Slider { id: valueSlider; Layout.fillWidth: true; from: 0; to: 100; value: 50 }
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Precise value")
                label2.text: qsTr("Use the step buttons or type a number.")
                label2.wrapMode: Text.Wrap
                SpinBox { from: 0; to: 100; value: 50; editable: true }
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use Slider for approximate adjustments such as volume. Use SpinBox when exact values and discrete steps matter.")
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
        implicitHeight: togglesLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: togglesLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("CheckBox and Switch")
                text2: qsTr("Represent independent choices and immediately applied on/off settings.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Independent choice")
                label2.text: qsTr("Select or clear this option without changing the switch.")
                label2.wrapMode: Text.Wrap
                CheckBox { text: qsTr("Check") }
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("On/off setting")
                label2.text: qsTr("Toggle an immediately applied preference.")
                label2.wrapMode: Text.Wrap
                Switch { text: qsTr("Switch") }
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use checkboxes for independent selections. Use switches for immediate settings when that matches the application pattern.")
                label2.wrapMode: Text.Wrap
            }
        }
    }
}
