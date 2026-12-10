import qs.modules.common
import qs.modules.common.widgets
import qs.services
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io

MouseArea {
    id: root
    property bool borderless: Config.options.bar.borderless
    readonly property var chargeState: Battery.chargeState
    readonly property bool isCharging: Battery.isCharging
    readonly property bool isPluggedIn: Battery.isPluggedIn
    readonly property real percentage: Battery.percentage
    readonly property bool isLow: percentage <= Config.options.battery.low / 100

    implicitWidth: batteryProgress.implicitWidth
    implicitHeight: Appearance.sizes.barHeight

    hoverEnabled: !Config.options.bar.tooltips.clickToShow

    // --- Propio: modo conservación de Lenovo (tope ~60 %). Tocar la batería lo alterna. ---
    property bool conservation: false
    readonly property string conservationCmd: `${Directories.home.replace("file://", "")}/.local/bin/battery-conservation`
    Process {
        id: conservationRead
        command: [root.conservationCmd, "status"]
        stdout: StdioCollector { onStreamFinished: root.conservation = text.startsWith("activa") }
    }
    Timer { // sysfs no avisa cambios: se relee cada 30 s y justo después de tocar
        id: conservationTimer
        interval: 30000; running: true; repeat: true; triggeredOnStart: true
        onTriggered: conservationRead.running = true
    }
    onClicked: {
        Quickshell.execDetached([root.conservationCmd, "toggle"]);
        root.conservation = !root.conservation;
        conservationTimer.restart();
    }

    ClippedProgressBar {
        id: batteryProgress
        anchors.centerIn: parent
        value: percentage
        highlightColor: (isLow && !isCharging) ? Appearance.m3colors.m3error : Appearance.colors.colOnSecondaryContainer

        Item {
            anchors.centerIn: parent
            width: batteryProgress.valueBarWidth
            height: batteryProgress.valueBarHeight

            RowLayout {
                anchors {
                    horizontalCenter: parent.horizontalCenter
                    bottom: parent.bottom
                    bottomMargin: (parent.height - height) / 2
                }
                spacing: 0

                MaterialSymbol { // propio: escudo = conservación activa
                    Layout.alignment: Qt.AlignVCenter
                    Layout.leftMargin: -2
                    Layout.rightMargin: 0
                    fill: 1
                    text: "shield"
                    iconSize: Appearance.font.pixelSize.smaller
                    visible: root.conservation
                }
                MaterialSymbol {
                    id: boltIcon
                    Layout.alignment: Qt.AlignVCenter
                    Layout.leftMargin: -2
                    Layout.rightMargin: -2
                    fill: 1
                    text: "bolt"
                    iconSize: Appearance.font.pixelSize.smaller
                    visible: isCharging && percentage < 1 // TODO: animation
                }
                StyledText {
                    Layout.alignment: Qt.AlignVCenter
                    font: batteryProgress.font
                    text: batteryProgress.text
                }
            }
        }
    }

    BatteryPopup {
        id: batteryPopup
        hoverTarget: root
        conservation: root.conservation
    }
}
