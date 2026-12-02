import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import org.mauikit.controls as Maui
import org.mauikit.filebrowsing as FB
import org.mauikit.accounts as MA

Maui.ScrollColumn
{
    id: control
    property string feedback: qsTr("Enter sample credentials to try the form.")
    readonly property list<Action> showcaseActions: [credentialsAction]

    Action
    {
        id: credentialsAction
        text: qsTr("Try credentials")
        icon.name: "im-user"
        enabled: true
        onTriggered: credentialsDialog.open()
    }

    clip: true
    spacing: Maui.Style.space.big

    Maui.SectionHeader
    {
        Layout.fillWidth: true
        text1: qsTr("MauiKit Accounts")
        text2: qsTr("Collect credentials or integrate the shared account list into application navigation.")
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
        implicitHeight: credentialsLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: credentialsLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("MA.CredentialsDialog")
                text2: qsTr("Collect a server, user name, and password using the framework form.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Button { action: credentialsAction }
            Label { Layout.fillWidth: true; text: control.feedback; wrapMode: Text.Wrap }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("This example accepts the form locally and clears its password. It does not sign in or register an account.")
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
        implicitHeight: accountsLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: accountsLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("MA.AccountsDialog and MA.AccountsMenuItem")
                text2: qsTr("Present configured accounts as a dialog or an account-switching menu.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Account list")
                label2.text: qsTr("This dialog manages the real account store. Its Add and Remove operations persist changes.")
                label2.wrapMode: Text.Wrap
                Button { text: qsTr("Open accounts"); onClicked: accountsDialog.open() }
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Account menu")
                label2.text: qsTr("Choose a configured account or open account management.")
                label2.wrapMode: Text.Wrap
                Maui.ToolButtonMenu { icon.name: "im-user"; MA.AccountsMenuItem {} }
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("Use AccountsDialog for account management and AccountsMenuItem when account switching belongs in an application menu.")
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
        implicitHeight: accountsApiLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: accountsApiLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Accounts backend")
                text2: qsTr("The Accounts singleton exposes account storage and selection without requiring either dialog.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Accounts.getCloudAccountsList()")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Return the configured cloud accounts as QML maps.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Accounts.registerAccount(account)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Persist an account map containing server, user, and credentials.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Accounts.removeAccount(index)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Remove an account by its list index.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Accounts.saveCalDavAccount(account) / removeCalDavAccount(url)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Persist or remove a calendar account.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Accounts.refresh()")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Reload the account model after storage changes.")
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

    MA.CredentialsDialog
    {
        id: credentialsDialog
        customServer: true
        onAccepted:
        {
            control.feedback = qsTr("Form accepted for %1; no account was saved.").arg(userField.text)
            close()
        }
        onClosed: passwordField.clear()
    }
    MA.AccountsDialog { id: accountsDialog }
}
