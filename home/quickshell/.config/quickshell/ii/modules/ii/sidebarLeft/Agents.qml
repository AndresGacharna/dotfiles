import qs
import qs.services
import qs.modules.common
import qs.modules.common.widgets
import qs.modules.common.functions
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io

/**
 * Agentes: abre agentes de IA de terminal (Claude Code, Antigravity, OpenCode)
 * en una kitty flotante, en la carpeta de proyecto elegida. Usa ~/.local/bin/ia-term.
 * Propio de ~/dotfiles (no viene de end-4).
 */
Item {
    id: root
    readonly property string home: FileUtils.trimFileProtocol(Directories.home)
    readonly property string launcher: `${root.home}/.local/bin/ia-term`

    property var agents: [
        { "id": "claude",   "name": "Claude Code", "desc": "Anthropic · agente de código", "icon": "auto_awesome" },
        { "id": "agy",      "name": "Antigravity", "desc": "Google · agente de código",    "icon": "rocket_launch" },
        { "id": "opencode", "name": "OpenCode",    "desc": "Abierto · cualquier modelo",   "icon": "terminal" },
    ]
    property list<string> folders: [root.home]
    property string folder: root.home
    property bool continueSession: false

    function prettyPath(path) {
        if (path === root.home) return "~";
        return path.split("/").pop();
    }

    function launch(agentId) {
        Quickshell.execDetached([root.launcher, agentId, root.folder, root.continueSession ? "--continue" : ""]);
        GlobalStates.sidebarLeftOpen = false;
    }

    // Lista de carpetas: ~, ~/dotfiles y los repos git más recientes
    Process {
        id: dirsProc
        command: [root.launcher, "--dirs"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                const list = text.trim().split("\n").filter(l => l.length > 0);
                if (root && list.length > 0) root.folders = list;
            }
        }
    }
    onVisibleChanged: if (visible) dirsProc.running = true

    StyledFlickable {
        anchors.fill: parent
        contentHeight: column.implicitHeight + 20
        clip: true

        ColumnLayout {
            id: column
            anchors {
                left: parent.left
                right: parent.right
                top: parent.top
                margins: 12
            }
            spacing: 10

            StyledText {
                text: "Agentes"
                font.pixelSize: Appearance.font.pixelSize.larger
                font.family: Appearance.font.family.title
                color: Appearance.colors.colOnLayer1
            }
            StyledText {
                Layout.fillWidth: true
                wrapMode: Text.Wrap
                text: "Se abren en una terminal flotante, en la carpeta elegida."
                font.pixelSize: Appearance.font.pixelSize.small
                color: Appearance.colors.colSubtext
            }

            // ---- Agentes ----
            Repeater {
                model: root.agents
                delegate: RippleButton {
                    id: agentButton
                    required property var modelData
                    Layout.fillWidth: true
                    implicitHeight: 62
                    buttonRadius: Appearance.rounding.normal
                    colBackground: Appearance.colors.colLayer2
                    colBackgroundHover: Appearance.colors.colLayer2Hover
                    colRipple: Appearance.colors.colLayer2Active
                    onClicked: root.launch(modelData.id)

                    contentItem: RowLayout {
                        implicitWidth: agentButton.width - agentButton.leftPadding - agentButton.rightPadding
                        spacing: 12
                        Rectangle {
                            Layout.leftMargin: 4
                            implicitWidth: 40
                            implicitHeight: 40
                            radius: 20
                            color: Appearance.colors.colPrimaryContainer
                            MaterialSymbol {
                                anchors.centerIn: parent
                                text: agentButton.modelData.icon
                                iconSize: Appearance.font.pixelSize.larger
                                fill: 1
                                color: Appearance.colors.colOnPrimaryContainer
                            }
                        }
                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 0
                            StyledText {
                                Layout.fillWidth: true
                                horizontalAlignment: Text.AlignLeft
                                text: agentButton.modelData.name
                                font.pixelSize: Appearance.font.pixelSize.normal
                                color: Appearance.colors.colOnLayer2
                            }
                            StyledText {
                                Layout.fillWidth: true
                                horizontalAlignment: Text.AlignLeft
                                text: agentButton.modelData.desc
                                font.pixelSize: Appearance.font.pixelSize.smaller
                                color: Appearance.colors.colSubtext
                            }
                        }
                        MaterialSymbol {
                            Layout.rightMargin: 6
                            text: "open_in_new"
                            iconSize: Appearance.font.pixelSize.large
                            color: Appearance.colors.colSubtext
                        }
                    }
                }
            }

            ConfigSwitch {
                buttonIcon: "history"
                text: "Continuar la última sesión"
                checked: root.continueSession
                onCheckedChanged: root.continueSession = checked
            }

            // ---- Carpeta ----
            StyledText {
                Layout.topMargin: 4
                text: "Carpeta"
                font.pixelSize: Appearance.font.pixelSize.normal
                color: Appearance.colors.colOnLayer1
            }
            Flow {
                Layout.fillWidth: true
                spacing: 6
                Repeater {
                    model: root.folders
                    delegate: RippleButton {
                        id: folderChip
                        required property string modelData
                        toggled: root.folder === modelData
                        implicitHeight: 32
                        horizontalPadding: 12
                        buttonRadius: Appearance.rounding.full
                        colBackground: Appearance.colors.colLayer2
                        colBackgroundHover: Appearance.colors.colLayer2Hover
                        onClicked: root.folder = modelData
                        contentItem: StyledText {
                            text: root.prettyPath(folderChip.modelData)
                            font.pixelSize: Appearance.font.pixelSize.small
                            color: folderChip.toggled ? Appearance.colors.colOnPrimary : Appearance.colors.colOnLayer2
                        }
                        StyledToolTip {
                            text: folderChip.modelData
                        }
                    }
                }
            }
            StyledText {
                Layout.fillWidth: true
                elide: Text.ElideMiddle
                text: root.folder
                font.pixelSize: Appearance.font.pixelSize.smaller
                font.family: Appearance.font.family.monospace
                color: Appearance.colors.colSubtext
            }
        }
    }
}
