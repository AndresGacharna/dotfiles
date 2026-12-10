import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "box"
        title: Translation.tr("Distro")
        
        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: 20
            Layout.topMargin: 10
            Layout.bottomMargin: 10
            IconImage {
                implicitSize: 80
                source: Quickshell.iconPath(SystemInfo.logo)
            }
            ColumnLayout {
                Layout.alignment: Qt.AlignVCenter
                // spacing: 10
                StyledText {
                    text: SystemInfo.distroName
                    font.pixelSize: Appearance.font.pixelSize.title
                }
                StyledText {
                    font.pixelSize: Appearance.font.pixelSize.normal
                    text: SystemInfo.homeUrl
                    textFormat: Text.MarkdownText
                    onLinkActivated: (link) => {
                        Qt.openUrlExternally(link)
                    }
                    PointingHandLinkHover {}
                }
            }
        }

        Flow {
            Layout.fillWidth: true
            spacing: 5

            RippleButtonWithIcon {
                materialIcon: "auto_stories"
                mainText: Translation.tr("Documentation")
                onClicked: {
                    Qt.openUrlExternally(SystemInfo.documentationUrl)
                }
            }
            RippleButtonWithIcon {
                materialIcon: "support"
                mainText: Translation.tr("Help & Support")
                onClicked: {
                    Qt.openUrlExternally(SystemInfo.supportUrl)
                }
            }
            RippleButtonWithIcon {
                materialIcon: "bug_report"
                mainText: Translation.tr("Report a Bug")
                onClicked: {
                    Qt.openUrlExternally(SystemInfo.bugReportUrl)
                }
            }
            RippleButtonWithIcon {
                materialIcon: "policy"
                materialIconFill: false
                mainText: Translation.tr("Privacy Policy")
                onClicked: {
                    Qt.openUrlExternally(SystemInfo.privacyPolicyUrl)
                }
            }
            
        }

    }
    // --- Propio (~/dotfiles): créditos propios + crédito a end-4 ---
    ContentSection {
        icon: "folder_managed"
        title: "Dotfiles"

        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: 20
            Layout.topMargin: 10
            Layout.bottomMargin: 10
            Image {
                sourceSize.width: 80
                sourceSize.height: 80
                source: `${Directories.home}/.config/fastfetch/logos/aetha.png`
                fillMode: Image.PreserveAspectFit
            }
            ColumnLayout {
                Layout.alignment: Qt.AlignVCenter
                StyledText {
                    text: "dotfiles · AndresGacharna"
                    font.pixelSize: Appearance.font.pixelSize.title
                }
                StyledText {
                    text: "https://github.com/AndresGacharna/dotfiles"
                    font.pixelSize: Appearance.font.pixelSize.normal
                    textFormat: Text.MarkdownText
                    onLinkActivated: (link) => {
                        Qt.openUrlExternally(link)
                    }
                    PointingHandLinkHover {}
                }
            }
        }

        Flow {
            Layout.fillWidth: true
            spacing: 5

            RippleButtonWithIcon {
                materialIcon: "auto_stories"
                mainText: "Documentación"
                onClicked: Qt.openUrlExternally("https://github.com/AndresGacharna/dotfiles#readme")
            }
            RippleButtonWithIcon {
                materialIcon: "adjust"
                materialIconFill: false
                mainText: "Issues"
                onClicked: Qt.openUrlExternally("https://github.com/AndresGacharna/dotfiles/issues")
            }
            RippleButtonWithIcon {
                materialIcon: "history"
                mainText: "De dónde sale cada cosa"
                onClicked: Qt.openUrlExternally("https://github.com/AndresGacharna/dotfiles/blob/main/UPSTREAM.md")
            }
        }
    }

    ContentSection {
        icon: "handshake"
        title: "Basado en"

        StyledText {
            Layout.fillWidth: true
            wrapMode: Text.Wrap
            text: "Esta configuración parte de **illogical-impulse**, de end-4 (dots-hyprland, licencia GPL-3.0): Quickshell, Hyprland y matugen. Gracias a end-4 y a sus colaboradores."
            textFormat: Text.MarkdownText
            font.pixelSize: Appearance.font.pixelSize.normal
            color: Appearance.colors.colOnLayer1
        }
        Flow {
            Layout.fillWidth: true
            spacing: 5
            RippleButtonWithIcon {
                materialIcon: "code"
                mainText: "end-4/dots-hyprland"
                onClicked: Qt.openUrlExternally("https://github.com/end-4/dots-hyprland")
            }
            RippleButtonWithIcon {
                materialIcon: "favorite"
                mainText: "Apoyar a end-4"
                onClicked: Qt.openUrlExternally("https://github.com/sponsors/end-4")
            }
        }
    }
}
