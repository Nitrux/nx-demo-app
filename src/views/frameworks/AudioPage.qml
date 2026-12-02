import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import org.mauikit.controls as Maui
import org.mauikit.filebrowsing as FB
import org.mauikit.audio as Audio

Maui.ScrollColumn
{
    id: control
    property string feedback: ""
    readonly property list<Action> showcaseActions: [openAudioAction, playAction, pauseAction, stopAction]

    Action
    {
        id: openAudioAction
        text: qsTr("Choose audio")
        icon.name: "document-open"
        enabled: true
        onTriggered: audioPicker.open()
    }

    Action
    {
        id: playAction
        text: qsTr("Play")
        icon.name: "media-playback-start"
        enabled: String(player.source).length > 0
        onTriggered: player.play()
    }

    Action
    {
        id: pauseAction
        text: qsTr("Pause or resume")
        icon.name: "media-playback-pause"
        enabled: player.state === Audio.MediaPlayer.Playing || player.state === Audio.MediaPlayer.Paused
        onTriggered: player.pause()
    }

    Action
    {
        id: stopAction
        text: qsTr("Stop")
        icon.name: "media-playback-stop"
        enabled: String(player.source).length > 0
        onTriggered: player.stop()
    }

    clip: true
    spacing: Maui.Style.space.big

    Maui.SectionHeader
    {
        Layout.fillWidth: true
        text1: qsTr("MauiKit Audio")
        text2: qsTr("Build playback interfaces around the framework MediaPlayer backend.")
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
        implicitHeight: audioLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: audioLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("Audio.MediaPlayer")
                text2: qsTr("Play a selected local audio file and inspect playback, volume, and position.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Button { action: openAudioAction }
            Label { Layout.fillWidth: true; text: String(player.source).length ? String(player.source) : qsTr("Choose an audio file. Playback starts only when you press Play."); wrapMode: Text.Wrap }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Playback")
                label2.text: [qsTr("Playing"), qsTr("Paused"), qsTr("Stopped"), qsTr("Buffering"), qsTr("Source error"), qsTr("Output error")][player.state]
                label2.wrapMode: Text.Wrap
                ToolButton { action: playAction; display: ToolButton.IconOnly; ToolTip.text: text; ToolTip.visible: hovered }
                ToolButton { action: pauseAction; display: ToolButton.IconOnly; ToolTip.text: text; ToolTip.visible: hovered }
                ToolButton { action: stopAction; display: ToolButton.IconOnly; ToolTip.text: text; ToolTip.visible: hovered }
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Volume")
                label2.text: qsTr("Adjust playback volume between zero and one hundred.")
                label2.wrapMode: Text.Wrap
                Slider { Layout.fillWidth: true; from: 0; to: 100; value: player.volume; onMoved: player.volume = Math.round(value) }
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("Position")
                label2.text: qsTr("%1 / %2 seconds").arg(Math.floor(player.elapsed / 1000)).arg(Math.floor(player.duration / 1000))
                label2.wrapMode: Text.Wrap
                Slider { Layout.fillWidth: true; from: 0; to: 1; value: player.position; enabled: player.duration > 0; onMoved: player.position = value }
            }
            Maui.FlexSectionItem { Layout.fillWidth: true; flat: false; visible: control.feedback.length > 0; iconSource: "emblem-error"; label1.text: qsTr("Playback error"); label2.text: control.feedback; label2.wrapMode: Text.Wrap }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: false
                iconSource: "emblem-info"
                label1.text: qsTr("Usage guidance")
                label2.text: qsTr("These buttons are a client of MediaPlayer. The exported PlayerControls QML file is currently a placeholder and provides no playback interface.")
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
        implicitHeight: audioApiLayout.implicitHeight + Maui.Style.contentMargins * 2

        ColumnLayout
        {
            id: audioApiLayout
            anchors.fill: parent
            anchors.margins: Maui.Style.contentMargins
            spacing: Maui.Style.space.small

            Maui.SectionHeader
            {
                Layout.fillWidth: true
                text1: qsTr("MediaPlayer backend API")
                text2: qsTr("The public slots and properties support an application-owned playback interface.")
                label1.wrapMode: Text.Wrap
                label2.wrapMode: Text.Wrap
            }

            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("play() / pause() / stop()")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Start or resume playback, toggle the paused state, or stop playback.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("seek(milliseconds)")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Move to an absolute playback time in milliseconds.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("volumeUp() / volumeDown()")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Adjust volume using the backend step.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("source, state, duration, elapsed, position")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Select a local URL and inspect playback. Position is normalized from zero to one; times are milliseconds.")
                label2.wrapMode: Text.Wrap
            }
            Maui.FlexSectionItem
            {
                Layout.fillWidth: true
                flat: true
                label1.text: qsTr("outputs / preferredOutput")
                label1.wrapMode: Text.Wrap
                label2.text: qsTr("Inspect available output backends and choose one by its short name.")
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

    Audio.MediaPlayer { id: player; onError: (message) => control.feedback = message }
    FB.FileDialog
    {
        id: audioPicker
        browser.settings.filters: ["*.mp3", "*.flac", "*.ogg", "*.opus", "*.wav", "*.m4a", "*.aac"]
        mode: FB.FileDialog.Open
        singleSelection: true
        onUrlsSelected: (urls) =>
        {
            if (!urls.length)
                return
            player.stop()
            control.feedback = ""
            player.source = urls[0]
            close()
        }
    }
}
