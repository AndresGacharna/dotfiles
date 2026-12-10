import qs.modules.common
import qs.services
import "layouts.js" as Layouts
import QtQuick
import QtQuick.Layouts

Item {
    id: root    
    // Propio: + Latinoamericano (layouts.js: makeLatam)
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
                    }
                }
            }
        }
    }
}
