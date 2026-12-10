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

    implicitWidth: batteryProgress.implicitWidth + (root.conservation ? shieldIcon.implicitWidth + 3 : 0)
    implicitHeight: Appearance.sizes.barHeight

    hoverEnabled: !Config.options.bar.tooltips.clickToShow

    // --- Propio: tope de carga (100 / 80 / 60, ver battery-conservation). Tocar alterna 100 <-> 80. ---
    property string batteryMode: "100"
    readonly property bool conservation: batteryMode !== "100"
    readonly property string conservationCmd: `${Directories.home.replace("file://", "")}/.local/bin/battery-conservation`
    Process {
        id: conservationRead
        command: [root.conservationCmd, "status"]
        stdout: StdioCollector { onStreamFinished: root.batteryMode = text.trim().split(" ")[0] || "100" }
    }
    Timer { // sysfs no avisa cambios: se relee cada 30 s y justo después de tocar
        id: conservationTimer
        interval: 30000; running: true; repeat: true; triggeredOnStart: true
        onTriggered: conservationRead.running = true
    }
    onClicked: {
        Quickshell.execDetached([root.conservationCmd, "toggle"]);
        root.batteryMode = root.batteryMode === "100" ? "80" : "100";
        conservationTimer.restart();
    }

    MaterialSymbol { // propio: escudo afuera, a la izquierda = conservación activa
        id: shieldIcon
        visible: root.conservation
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        fill: 1
        text: "shield"
        iconSize: Appearance.font.pixelSize.normal
        color: Appearance.colors.colOnLayer1
    }

    ClippedProgressBar {
        id: batteryProgress
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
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
        batteryMode: root.batteryMode
    }
}
