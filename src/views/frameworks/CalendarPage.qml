import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import org.mauikit.controls as Maui
import org.mauikit.filebrowsing as FB
import org.mauikit.calendar as Cal

Maui.ScrollColumn
{
    id: control
    property string feedback: qsTr("Choose a date or time.")
    readonly property list<Action> showcaseActions: [todayAction]

    Action
    {
        id: todayAction
        text: qsTr("Current month")
        icon.name: "view-calendar"
        onTriggered:
        {
            const today = new Date()
            daysGrid.year = today.getFullYear()
            daysGrid.month = today.getMonth() + 1
            control.feedback = Qt.formatDate(today, "dddd, d MMMM yyyy")
        }
    }

    clip: true
    spacing: Maui.Style.space.big

    Maui.SectionHeader
    {
        Layout.fillWidth: true
        text1: qsTr("MauiKit Calendar")
        text2: qsTr("Choose dates and times or compose an interface around the calendar models.")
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
        implicitHeight: dateComboLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: dateComboLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Cal.DateComboBox and Cal.TimeComboBox")
                text2: qsTr("Offer date and time selection without keeping a full calendar permanently visible.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Date")
                label2.text: qsTr("The popup uses the framework DatePicker.")
                label2.wrapMode: Text.Wrap
                Cal.DateComboBox { onDatePicked: (date) => control.feedback = Qt.formatDate(date, "dddd, d MMMM yyyy") }
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Time")
                label2.text: qsTr("The popup uses the framework TimePicker.")
                label2.wrapMode: Text.Wrap
                Cal.TimeComboBox { onTimePicked: (time) => control.feedback = Qt.formatTime(time, "hh:mm") }
            }
            Label { Layout.fillWidth: true; text: control.feedback; wrapMode: Text.Wrap }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use the combo boxes for compact forms. DatePicker and TimePicker are their full-size counterparts when selection is the main task.")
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
        implicitHeight: daysLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: daysLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Cal.DaysGrid")
                text2: qsTr("Present a month of dates and react to the selected day.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Cal.DaysGrid
            {
                id: daysGrid
                Layout.fillWidth: true
                Layout.preferredHeight: control.availableHeight
                year: new Date().getFullYear()
                month: new Date().getMonth() + 1
                onDateClicked: (date) => control.feedback = Qt.formatDate(date, "dddd, d MMMM yyyy")
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use DaysGrid for a date-focused interface. It emits dateClicked without creating or modifying an event.")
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
        implicitHeight: calendarControlsLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: calendarControlsLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Calendar view controls")
                text2: qsTr("Choose a view according to the time span and data your application supplies.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("MonthView / WeekView / DayView / YearView")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Browse calendar events at the corresponding time scale.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("MonthsGrid / YearsGrid / DayGridView / DayLabelsBar")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Compose calendar navigation and day layouts from smaller controls.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("EventPage / EventTimeline")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Edit an incidence or show events on a timeline using configured calendar data.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("CollectionComboBox")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Choose a calendar collection using MIME-type and access-right filters.")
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
        implicitHeight: calendarApiLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: calendarApiLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("CalendarManager backend")
                text2: qsTr("These functions operate on the configured calendar store.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("importFile(filePath) / exportFile(filePath)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Import or export calendar data.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("searchIncidences(query)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Return matching incidences as QML maps.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("eventsForDate(date) / upcomingEvents(days) / todos()")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Read events and tasks for application-owned views; eventsForDate accepts an ISO date string.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("addCollection(name) / removeCollection(collectionId)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Persist calendar collection changes.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("syncCalDav(url, username, password, collectionId)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Synchronize a remote calendar when explicitly requested.")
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
}
