import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Services.SystemTray

Repeater {
    id: tray

    // janela da barra (PanelWindow)
    property var barWindow: null

    // permite mostrar a bandeja so em um monitor
    property bool active: true

    property string fontFamily: "Iosevka Term Nerd Font"
    property int fontSize: 14

    model: active ? SystemTray.items : []

    delegate: Item {
        id: trayItem

        required property SystemTrayItem modelData

        Layout.preferredWidth: 16
        Layout.preferredHeight: 16
        Layout.alignment: Qt.AlignVCenter
        Layout.rightMargin: 8

        Image {
            anchors.fill: parent
            source: trayItem.modelData.icon
            fillMode: Image.PreserveAspectFit
            smooth: true
            sourceSize.width: 16
            sourceSize.height: 16
        }

        MouseArea {
            anchors.fill: parent
            acceptedButtons: Qt.LeftButton | Qt.MiddleButton | Qt.RightButton
            cursorShape: Qt.PointingHandCursor

            onClicked: mouse => {
                if (mouse.button === Qt.LeftButton) {
                    trayItem.modelData.activate();
                } else if (mouse.button === Qt.MiddleButton) {
                    trayItem.modelData.secondaryActivate();
                } else if (mouse.button === Qt.RightButton && trayItem.modelData.hasMenu) {
                    if (popup.visible)
                        popup.visible = false;
                    else
                        popup.open();
                }
            }
        }

        // fecha o menu ao clicar fora dele
        HyprlandFocusGrab {
            windows: [popup]
            active: popup.visible
            onCleared: popup.visible = false
        }

        QsMenuOpener {
            id: opener
            // raiz do menu, ou o submenu em que o usuario entrou
            menu: popup.current ?? trayItem.modelData.menu
        }

        PopupWindow {
            id: popup

            // null = menu principal; senao, a entrada cujo submenu esta aberto
            property var current: null

            visible: false
            color: "transparent"

            anchor.window: tray.barWindow
            anchor.adjustment: PopupAdjustment.Slide

            implicitWidth: 220
            implicitHeight: panel.implicitHeight

            function open() {
                current = null;
                const p = trayItem.mapToItem(null, 0, 0);
                anchor.rect.x = p.x;
                anchor.rect.y = tray.barWindow.height;
                anchor.rect.width = trayItem.width;
                anchor.rect.height = 1;
                visible = true;
            }

            Rectangle {
                id: panel
                width: parent.width
                implicitHeight: col.implicitHeight + 12

                color: Qt.rgba(Colors.colBg.r, Colors.colBg.g, Colors.colBg.b, 0.95)
                border.color: Qt.alpha(Colors.colFg, 0.12)
                border.width: 1
                radius: 8

                Column {
                    id: col
                    anchors {
                        top: parent.top
                        left: parent.left
                        right: parent.right
                        margins: 6
                    }
                    spacing: 0

                    // "voltar" quando estiver dentro de um submenu
                    Rectangle {
                        visible: popup.current !== null
                        width: col.width
                        height: visible ? 28 : 0
                        radius: 5
                        color: backArea.containsMouse ? Qt.alpha(Colors.colFg, 0.10) : "transparent"

                        Text {
                            anchors.verticalCenter: parent.verticalCenter
                            anchors.left: parent.left
                            anchors.leftMargin: 8
                            text: "‹  Voltar"
                            color: Colors.colFg
                            font.family: tray.fontFamily
                            font.pixelSize: tray.fontSize
                        }

                        MouseArea {
                            id: backArea
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: popup.current = null
                        }
                    }

                    Repeater {
                        model: opener.children

                        delegate: Item {
                            id: entry

                            required property var modelData

                            width: col.width
                            height: modelData.isSeparator ? 9 : 28

                            // separador
                            Rectangle {
                                visible: entry.modelData.isSeparator
                                anchors.centerIn: parent
                                width: parent.width - 12
                                height: 1
                                color: Qt.alpha(Colors.colFg, 0.15)
                            }

                            // item normal
                            Rectangle {
                                visible: !entry.modelData.isSeparator
                                anchors.fill: parent
                                radius: 5
                                color: entryArea.containsMouse && entry.modelData.enabled
                                    ? Qt.alpha(Colors.colFg, 0.10)
                                    : "transparent"

                                Text {
                                    anchors.verticalCenter: parent.verticalCenter
                                    anchors.left: parent.left
                                    anchors.leftMargin: 8
                                    anchors.right: arrow.left
                                    anchors.rightMargin: 8
                                    text: entry.modelData.text
                                    color: Colors.colFg
                                    opacity: entry.modelData.enabled ? 1.0 : 0.4
                                    elide: Text.ElideRight
                                    font.family: tray.fontFamily
                                    font.pixelSize: tray.fontSize
                                }

                                Text {
                                    id: arrow
                                    visible: entry.modelData.hasChildren
                                    anchors.verticalCenter: parent.verticalCenter
                                    anchors.right: parent.right
                                    anchors.rightMargin: 8
                                    text: "›"
                                    color: Colors.colFg
                                    font.family: tray.fontFamily
                                    font.pixelSize: tray.fontSize
                                }

                                MouseArea {
                                    id: entryArea
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    enabled: entry.modelData.enabled

                                    onClicked: {
                                        if (entry.modelData.hasChildren) {
                                            popup.current = entry.modelData;
                                        } else {
                                            entry.modelData.triggered();
                                            popup.visible = false;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
