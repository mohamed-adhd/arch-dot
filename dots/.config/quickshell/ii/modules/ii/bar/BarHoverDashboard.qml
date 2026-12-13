pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects
import Quickshell
import qs
import qs.services
import qs.modules.common
import qs.modules.common.widgets
import qs.modules.ii.mediaControls

StyledPopup {
    id: root
    keepOpenWhenHovered: true
    popupColor: Appearance.colors.colLayer0
    popupRadius: Appearance.rounding.large

    property int currentTab: 0
    property date viewingDate: new Date()
    property date selectedDate: new Date()
    readonly property var player: MprisController.activePlayer

    function formatKB(kb) {
        return `${(kb / (1024 * 1024)).toFixed(1)} GB`;
    }

    ColumnLayout {
        id: panel
        spacing: 12
        implicitWidth: 920
        implicitHeight: 420

        RowLayout {
            id: tabs
            Layout.fillWidth: true
            spacing: 6

            IconAndTextToolbarButton {
                Layout.fillWidth: true
                Layout.preferredHeight: 42
                text: "Dashboard"
                iconText: "dashboard"
                toggled: root.currentTab === 0
                onClicked: root.currentTab = 0
            }
            IconAndTextToolbarButton {
                Layout.fillWidth: true
                Layout.preferredHeight: 42
                text: "Media"
                iconText: "queue_music"
                toggled: root.currentTab === 1
                onClicked: root.currentTab = 1
            }
            IconAndTextToolbarButton {
                Layout.fillWidth: true
                Layout.preferredHeight: 42
                text: "Performance"
                iconText: "speed"
                toggled: root.currentTab === 2
                onClicked: root.currentTab = 2
            }
            IconAndTextToolbarButton {
                Layout.fillWidth: true
                Layout.preferredHeight: 42
                text: "Weather"
                iconText: "cloud"
                toggled: root.currentTab === 3
                onClicked: root.currentTab = 3
            }
        }

        Item {
            Layout.fillWidth: true
            Layout.preferredHeight: 3
            Rectangle {
                anchors.verticalCenter: parent.verticalCenter
                width: parent.width
                height: 1
                color: Appearance.colors.colOutlineVariant
            }
            Rectangle {
                x: parent.width * root.currentTab / 4
                width: parent.width / 4
                height: 3
                radius: height / 2
                color: Appearance.colors.colPrimary
                Behavior on x {
                    NumberAnimation {
                        duration: Appearance.animation.elementMove.duration
                        easing.type: Appearance.animation.elementMove.type
                    }
                }
            }
        }

        StackLayout {
            id: pages
            Layout.fillWidth: true
            Layout.fillHeight: true
            currentIndex: root.currentTab

            // Dashboard: user card and month calendar.
            Item {
                RowLayout {
                    anchors.fill: parent
                    spacing: 12

                    Rectangle {
                        Layout.preferredWidth: 270
                        Layout.fillHeight: true
                        radius: Appearance.rounding.large
                        color: Appearance.colors.colPrimaryContainer
                        border.width: 1
                        border.color: Appearance.colors.colOutlineVariant

                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 18
                            spacing: 8

                            Item {
                                Layout.alignment: Qt.AlignHCenter
                                Layout.preferredWidth: 96
                                Layout.preferredHeight: 96
                                Image {
                                    id: avatar
                                    anchors.fill: parent
                                    source: Quickshell.shellPath("assets/lock/mohamed.jpeg")
                                    fillMode: Image.PreserveAspectCrop
                                    asynchronous: true
                                    layer.enabled: true
                                    layer.effect: OpacityMask {
                                        maskSource: Rectangle {
                                            width: avatar.width
                                            height: avatar.height
                                            radius: width / 2
                                        }
                                    }
                                }
                            }

                            StyledText {
                                Layout.fillWidth: true
                                horizontalAlignment: Text.AlignHCenter
                                text: SystemInfo.username
                                font.pixelSize: Appearance.font.pixelSize.large
                                font.weight: Font.DemiBold
                                color: Appearance.colors.colOnPrimaryContainer
                            }
                            StyledText {
                                Layout.fillWidth: true
                                horizontalAlignment: Text.AlignHCenter
                                text: DateTime.longDate
                                font.pixelSize: Appearance.font.pixelSize.small
                                color: Appearance.colors.colOnPrimaryContainer
                                wrapMode: Text.WordWrap
                            }
                            StyledText {
                                Layout.fillWidth: true
                                horizontalAlignment: Text.AlignHCenter
                                text: DateTime.time
                                font.pixelSize: 30
                                font.weight: Font.Medium
                                color: Appearance.colors.colOnPrimaryContainer
                            }

                            Rectangle {
                                Layout.fillWidth: true
                                Layout.preferredHeight: 1
                                color: Appearance.colors.colPrimaryContainerActive
                            }

                            StyledText {
                                Layout.fillWidth: true
                                horizontalAlignment: Text.AlignHCenter
                                text: `${GitPushStats.today} pushes today · ${GitPushStats.commitsToday} commits`
                                font.pixelSize: Appearance.font.pixelSize.small
                                color: Appearance.colors.colOnPrimaryContainer
                            }
                            StyledText {
                                Layout.fillWidth: true
                                horizontalAlignment: Text.AlignHCenter
                                text: `${GitPushStats.total.toLocaleString()} total pushes`
                                font.pixelSize: Appearance.font.pixelSize.small
                                color: Appearance.colors.colOnPrimaryContainer
                            }
                            Item { Layout.fillHeight: true }
                            StyledText {
                                Layout.fillWidth: true
                                horizontalAlignment: Text.AlignHCenter
                                text: `${SystemInfo.distroName} · ${DateTime.uptime}`
                                font.pixelSize: Appearance.font.pixelSize.smaller
                                color: Appearance.colors.colOnPrimaryContainer
                                elide: Text.ElideRight
                            }
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        radius: Appearance.rounding.large
                        color: Appearance.colors.colLayer1
                        border.width: 1
                        border.color: Appearance.colors.colOutlineVariant

                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 16
                            spacing: 4

                            RowLayout {
                                Layout.fillWidth: true
                                StyledText {
                                    Layout.fillWidth: true
                                    text: root.viewingDate.toLocaleDateString(Qt.locale(), "MMMM yyyy")
                                    font.pixelSize: Appearance.font.pixelSize.large
                                    font.weight: Font.Medium
                                    color: Appearance.colors.colOnSurface
                                }
                                IconToolbarButton {
                                    Layout.preferredWidth: 34
                                    Layout.preferredHeight: 34
                                    text: "chevron_left"
                                    onClicked: root.viewingDate = new Date(root.viewingDate.getFullYear(), root.viewingDate.getMonth() - 1, 1)
                                }
                                IconToolbarButton {
                                    Layout.preferredWidth: 34
                                    Layout.preferredHeight: 34
                                    text: "chevron_right"
                                    onClicked: root.viewingDate = new Date(root.viewingDate.getFullYear(), root.viewingDate.getMonth() + 1, 1)
                                }
                            }

                            DayOfWeekRow {
                                Layout.fillWidth: true
                                locale: Qt.locale()
                                delegate: StyledText {
                                    required property var model
                                    horizontalAlignment: Text.AlignHCenter
                                    text: model.shortName
                                    font.pixelSize: Appearance.font.pixelSize.smaller
                                    color: Appearance.colors.colSubtext
                                }
                            }

                            MonthGrid {
                                id: monthGrid
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                month: root.viewingDate.getMonth()
                                year: root.viewingDate.getFullYear()
                                locale: Qt.locale()
                                spacing: 4

                                delegate: Rectangle {
                                    required property var model
                                    implicitWidth: 72
                                    implicitHeight: 34
                                    radius: Appearance.rounding.small
                                    property bool picked: root.selectedDate.getFullYear() === model.date.getFullYear()
                                        && root.selectedDate.getMonth() === model.date.getMonth()
                                        && root.selectedDate.getDate() === model.date.getDate()
                                    color: model.today ? Appearance.colors.colPrimary
                                        : picked ? Appearance.colors.colSecondaryContainer : "transparent"

                                    StyledText {
                                        anchors.centerIn: parent
                                        text: model.day
                                        font.pixelSize: Appearance.font.pixelSize.small
                                        color: model.today ? Appearance.colors.colOnPrimary
                                            : parent.picked ? Appearance.colors.colOnSecondaryContainer
                                            : Appearance.colors.colOnSurface
                                        opacity: model.month === monthGrid.month ? 1 : 0.35
                                    }
                                    MouseArea {
                                        anchors.fill: parent
                                        onClicked: {
                                            root.selectedDate = model.date;
                                            if (model.month !== monthGrid.month)
                                                root.viewingDate = new Date(model.year, model.month, 1);
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }

            // Media: reuse the shell's existing artwork-driven player component.
            Item {
                PlayerControl {
                    anchors.fill: parent
                    player: root.player
                    radius: Appearance.rounding.large
                }
            }

            // Performance: live CPU, memory, swap, and battery readings.
            Item {
                GridLayout {
                    anchors.fill: parent
                    columns: 2
                    rowSpacing: 12
                    columnSpacing: 12

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        radius: Appearance.rounding.large
                        color: Appearance.colors.colPrimaryContainer
                        border.width: 1
                        border.color: Appearance.colors.colOutlineVariant
                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 18
                            spacing: 10
                            RowLayout {
                                Layout.fillWidth: true
                                MaterialSymbol { text: "memory"; iconSize: 26; color: Appearance.colors.colOnPrimaryContainer }
                                StyledText { text: "Memory"; font.pixelSize: Appearance.font.pixelSize.large; color: Appearance.colors.colOnPrimaryContainer }
                                Item { Layout.fillWidth: true }
                                StyledText { text: `${Math.round(ResourceUsage.memoryUsedPercentage * 100)}%`; font.pixelSize: Appearance.font.pixelSize.large; color: Appearance.colors.colOnPrimaryContainer }
                            }
                            StyledProgressBar {
                                Layout.fillWidth: true
                                value: ResourceUsage.memoryUsedPercentage
                                highlightColor: Appearance.colors.colPrimary
                                trackColor: Appearance.colors.colPrimaryContainerActive
                            }
                            StyledText {
                                Layout.fillWidth: true
                                text: `${root.formatKB(ResourceUsage.memoryUsed)} used · ${root.formatKB(ResourceUsage.memoryFree)} free`
                                color: Appearance.colors.colOnPrimaryContainer
                            }
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        radius: Appearance.rounding.large
                        color: Appearance.colors.colSecondaryContainer
                        border.width: 1
                        border.color: Appearance.colors.colOutlineVariant
                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 18
                            spacing: 10
                            RowLayout {
                                Layout.fillWidth: true
                                MaterialSymbol { text: "speed"; iconSize: 26; color: Appearance.colors.colOnSecondaryContainer }
                                StyledText { text: "CPU"; font.pixelSize: Appearance.font.pixelSize.large; color: Appearance.colors.colOnSecondaryContainer }
                                Item { Layout.fillWidth: true }
                                StyledText { text: `${Math.round(ResourceUsage.cpuUsage * 100)}%`; font.pixelSize: Appearance.font.pixelSize.large; color: Appearance.colors.colOnSecondaryContainer }
                            }
                            StyledProgressBar {
                                Layout.fillWidth: true
                                value: ResourceUsage.cpuUsage
                                highlightColor: Appearance.colors.colSecondary
                                trackColor: Appearance.colors.colSecondaryContainerActive
                            }
                            StyledText {
                                Layout.fillWidth: true
                                text: "Current processor load"
                                color: Appearance.colors.colOnSecondaryContainer
                            }
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        radius: Appearance.rounding.large
                        color: Appearance.colors.colTertiaryContainer
                        border.width: 1
                        border.color: Appearance.colors.colOutlineVariant
                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 18
                            spacing: 10
                            RowLayout {
                                Layout.fillWidth: true
                                MaterialSymbol { text: "swap_horiz"; iconSize: 26; color: Appearance.colors.colOnTertiaryContainer }
                                StyledText { text: "Swap"; font.pixelSize: Appearance.font.pixelSize.large; color: Appearance.colors.colOnTertiaryContainer }
                                Item { Layout.fillWidth: true }
                                StyledText { text: `${Math.round(ResourceUsage.swapUsedPercentage * 100)}%`; font.pixelSize: Appearance.font.pixelSize.large; color: Appearance.colors.colOnTertiaryContainer }
                            }
                            StyledProgressBar {
                                Layout.fillWidth: true
                                value: ResourceUsage.swapUsedPercentage
                                highlightColor: Appearance.colors.colTertiary
                                trackColor: Appearance.colors.colTertiaryContainerActive
                            }
                            StyledText {
                                Layout.fillWidth: true
                                text: ResourceUsage.swapTotal > 0 ? `${root.formatKB(ResourceUsage.swapUsed)} used · ${root.formatKB(ResourceUsage.swapFree)} free` : "No swap configured"
                                color: Appearance.colors.colOnTertiaryContainer
                            }
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        radius: Appearance.rounding.large
                        color: Appearance.colors.colLayer1
                        border.width: 1
                        border.color: Appearance.colors.colOutlineVariant
                        RowLayout {
                            anchors.fill: parent
                            anchors.margins: 20
                            MaterialSymbol {
                                text: Battery.available ? "battery_android_full" : "battery_unknown"
                                iconSize: 38
                                color: Appearance.colors.colPrimary
                            }
                            ColumnLayout {
                                StyledText { text: "Battery"; font.pixelSize: Appearance.font.pixelSize.large; color: Appearance.colors.colOnSurface }
                                StyledText {
                                    text: Battery.available ? `${Math.round(Battery.percentage * 100)}%${Battery.isCharging ? " · Charging" : ""}` : "Not available"
                                    font.pixelSize: Appearance.font.pixelSize.normal
                                    color: Appearance.colors.colOnSurfaceVariant
                                }
                            }
                        }
                    }
                }
            }

            // Weather: shell forecast values on a theme-colored feature card.
            Item {
                ColumnLayout {
                    anchors.fill: parent
                    spacing: 12

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 150
                        radius: Appearance.rounding.large
                        color: Appearance.colors.colSecondaryContainer
                        border.width: 1
                        border.color: Appearance.colors.colOutlineVariant

                        RowLayout {
                            anchors.fill: parent
                            anchors.margins: 24
                            spacing: 22
                            MaterialSymbol {
                                text: Icons.getWeatherIcon(Weather.data?.wCode) ?? "cloud"
                                iconSize: 82
                                color: Appearance.colors.colOnSecondaryContainer
                            }
                            ColumnLayout {
                                Layout.fillWidth: true
                                StyledText {
                                    text: Weather.data?.temp ?? "--°"
                                    font.pixelSize: 52
                                    font.weight: Font.DemiBold
                                    color: Appearance.colors.colOnSecondaryContainer
                                }
                                StyledText {
                                    text: Weather.data?.city ?? "Weather"
                                    font.pixelSize: Appearance.font.pixelSize.large
                                    color: Appearance.colors.colOnSecondaryContainer
                                }
                                StyledText {
                                    text: Weather.data?.tempFeelsLike ?? ""
                                    font.pixelSize: Appearance.font.pixelSize.small
                                    color: Appearance.colors.colOnSecondaryContainer
                                }
                            }
                        }
                    }

                    GridLayout {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        columns: 2
                        rowSpacing: 12
                        columnSpacing: 12

                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: Appearance.rounding.large
                            color: Appearance.colors.colLayer1
                            ColumnLayout {
                                anchors.fill: parent
                                anchors.margins: 18
                                MaterialSymbol { text: "water_drop"; color: Appearance.colors.colPrimary; iconSize: 26 }
                                StyledText { text: "Humidity"; color: Appearance.colors.colOnSurfaceVariant }
                                StyledText { text: Weather.data?.humidity ?? "—"; font.pixelSize: Appearance.font.pixelSize.large; color: Appearance.colors.colOnSurface }
                            }
                        }
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: Appearance.rounding.large
                            color: Appearance.colors.colLayer1
                            ColumnLayout {
                                anchors.fill: parent
                                anchors.margins: 18
                                MaterialSymbol { text: "air"; color: Appearance.colors.colSecondary; iconSize: 26 }
                                StyledText { text: "Wind"; color: Appearance.colors.colOnSurfaceVariant }
                                StyledText { text: Weather.data?.wind ?? "—"; font.pixelSize: Appearance.font.pixelSize.large; color: Appearance.colors.colOnSurface }
                            }
                        }
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: Appearance.rounding.large
                            color: Appearance.colors.colLayer1
                            ColumnLayout {
                                anchors.fill: parent
                                anchors.margins: 18
                                MaterialSymbol { text: "wb_sunny"; color: Appearance.colors.colTertiary; iconSize: 26 }
                                StyledText { text: "UV index"; color: Appearance.colors.colOnSurfaceVariant }
                                StyledText { text: Weather.data?.uv ?? "—"; font.pixelSize: Appearance.font.pixelSize.large; color: Appearance.colors.colOnSurface }
                            }
                        }
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: Appearance.rounding.large
                            color: Appearance.colors.colLayer1
                            ColumnLayout {
                                anchors.fill: parent
                                anchors.margins: 18
                                MaterialSymbol { text: "rainy"; color: Appearance.colors.colPrimary; iconSize: 26 }
                                StyledText { text: "Precipitation"; color: Appearance.colors.colOnSurfaceVariant }
                                StyledText { text: Weather.data?.precip ?? "—"; font.pixelSize: Appearance.font.pixelSize.large; color: Appearance.colors.colOnSurface }
                            }
                        }
                    }
                }
            }
        }
    }
}
