// SPDX-License-Identifier: GPL-3.0-or-later
// Based on Index BrowserLayout.qml by Camilo Higuita and Nitrux Latinoamericana S.C.

import QtQuick
import QtQuick.Controls
import QtQuick.Effects
import org.mauikit.controls as Maui

Pane
{
    id: _pane
    required property Item dragTarget
    property list<Action> actions
    property int rows: 2
    Maui.Theme.colorSet: Maui.Theme.Complementary
    Maui.Theme.inherit: false

    x: _pane.dragTarget.width - width - Maui.Style.space.big
    y: _pane.dragTarget.height - height - Maui.Style.space.big
    background: Rectangle
    {
        radius: Maui.Style.radiusV
        color: Maui.Theme.alternateBackgroundColor
        border.color: Maui.Theme.alternateBackgroundColor
        layer.enabled: GraphicsInfo.api !== GraphicsInfo.Software
        layer.effect: MultiEffect
        {
            autoPaddingEnabled: true
            shadowEnabled: true
            shadowColor: "#000000"
        }
    }

    ScaleAnimator on scale
    {
        from: 0
        to: 1
        duration: Maui.Style.units.longDuration
        running: visible
        easing.type: Easing.OutInQuad
    }

    OpacityAnimator on opacity
    {
        from: 0
        to: 1
        duration: Maui.Style.units.longDuration
        running: visible
    }

    contentItem: Row
    {
        spacing: Maui.Style.defaultSpacing

        Item
        {
            id: _dragHandle
            width: Maui.Style.space.big
            height: _actionsGrid.implicitHeight

            Row
            {
                anchors.centerIn: parent
                spacing: Maui.Style.space.small / 2

                Repeater
                {
                    model: 2

                    Column
                    {
                        spacing: Maui.Style.space.small / 2

                        Repeater
                        {
                            model: 4

                            Rectangle
                            {
                                width: Maui.Style.space.tiny / 2
                                height: width
                                radius: width / 2
                                color: Maui.Theme.textColor
                                opacity: _dragHandleHandler.active ? 0.9 : 0.55
                            }
                        }
                    }
                }
            }

            DragHandler
            {
                id: _dragHandleHandler
                target: _pane
                xAxis.maximum: _pane.dragTarget.width - _pane.width
                xAxis.minimum: 0

                yAxis.enabled : false

                onActiveChanged:
                {
                    if(!active)
                    {
                        const pos = centroid.velocity.x
                        _pane.x = Qt.binding(()=> { return pos < 0 ? Maui.Style.space.big : _pane.dragTarget.width - _pane.width - Maui.Style.space.big })
                        _pane.y = Qt.binding(()=> { return _pane.dragTarget.height - _pane.height - Maui.Style.space.big })
                    }
                }
            }

            HoverHandler
            {
                cursorShape: _dragHandleHandler.active ? Qt.ClosedHandCursor : Qt.OpenHandCursor
            }
        }

        Grid
        {
            id: _actionsGrid
            columns: Math.max(1, Math.ceil(_pane.actions.length / _pane.rows))
            rows: _pane.rows
            spacing: Maui.Style.space.tiny

            Repeater
            {
                model: _pane.actions

                ToolButton
                {
                    id: _actionButton
                    readonly property bool destructive: modelData && modelData.Maui.Controls.status === Maui.Controls.Negative
                    Maui.Theme.colorSet: Maui.Theme.Complementary
                    Maui.Controls.status: modelData && modelData.Maui.Controls.status ? modelData.Maui.Controls.status : Maui.Controls.Normal

                    action: Action
                    {
                        text: modelData.text
                        icon.name: modelData.icon.name
                    }
                    display: ToolButton.IconOnly
                    flat: false
                    icon.color: destructive ? "#fafafa" : _actionButton.color

                    background: Rectangle
                    {
                        radius: Maui.Style.radiusV
                        color: _actionButton.destructive
                            ? (_actionButton.pressed || _actionButton.down || _actionButton.checked
                               ? Qt.darker(Maui.Theme.negativeBackgroundColor, 1.12)
                               : (_actionButton.hovered
                                  ? Qt.lighter(Maui.Theme.negativeBackgroundColor, 1.05)
                                  : Maui.Theme.negativeBackgroundColor))
                            : (_actionButton.pressed || _actionButton.down || _actionButton.checked
                               ? _actionButton.Maui.Theme.highlightColor
                               : (_actionButton.highlighted || _actionButton.hovered
                                  ? _actionButton.Maui.Theme.hoverColor
                                  : _actionButton.Maui.Theme.backgroundColor))

                        function statusBorderColor()
                        {
                            switch(_actionButton.Maui.Controls.status)
                            {
                            case Maui.Controls.Positive:
                                return _actionButton.Maui.Theme.positiveBackgroundColor
                            case Maui.Controls.Negative:
                                return _actionButton.Maui.Theme.negativeBackgroundColor
                            case Maui.Controls.Neutral:
                                return _actionButton.Maui.Theme.neutralBackgroundColor
                            case Maui.Controls.Normal:
                            default:
                                return "transparent"
                            }
                        }

                        border.color: _actionButton.destructive
                            ? "transparent"
                            : (_actionButton.Maui.Controls.status ? statusBorderColor() : "transparent")
                    }
                }
            }
        }
    }
}
