import qs.modules.common
import qs.services
import "layouts.js" as Layouts
import QtQuick
import QtMultimedia
import Quickshell
import QtQuick.Layouts

Item {
    id: root    
    // Propio: + Latinoamericano (layouts.js: makeLatam). Teclas: ver layouts.js (incluye Super)
    property var layouts: {
        const all = Object.assign({}, Layouts.byName);
        all["Latinoamericano"] = Layouts.makeLatam(Layouts.byName["English (US)"]);
        return all;
    }
    // Propio: sigue el idioma activo de Hyprland (us,latam); si no, el de la config
    readonly property bool systemIsLatam: /latam|Latin American/.test(HyprlandXkb.currentLayoutCode + " " + HyprlandXkb.currentLayoutName)
    property var activeLayoutName: systemIsLatam ? "Latinoamericano"
        : (layouts.hasOwnProperty(Config.options?.osk.layout)) ? Config.options?.osk.layout
        : Layouts.defaultLayout
    property var currentLayout: layouts[activeLayoutName]

    // Propio: clic suave al tocar una tecla (SoundEffect: baja latencia, un solo objeto para todas)
    property bool keySound: true
    SoundEffect {
        id: clickSound
        source: Quickshell.shellPath("assets/sounds/osk-click.wav")
        volume: 0.6
    }

    implicitWidth: keyRows.implicitWidth
    implicitHeight: keyRows.implicitHeight

    ColumnLayout {
        id: keyRows
        anchors.fill: parent
        spacing: 5

        Repeater {
            model: root.currentLayout.keys

            delegate: RowLayout {
                id: keyRow
                required property var modelData
                spacing: 5
                
                Repeater {
                    model: modelData
                    // A normal key looks like this: {label: "a", labelShift: "A", shape: "normal", keycode: 30, type: "normal"}
                    delegate: OskKey { 
                        required property var modelData
                        keyData: modelData
                        onKeyDown: if (root.keySound) clickSound.play()
                    }
                }
            }
        }
    }
}
