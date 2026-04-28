import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick.Effects

Item {
    id: root
    property var island

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: island.s(24)
        spacing: island.s(16)

        RowLayout {
            Layout.fillWidth: true
            Text {
                text: "File Container"
                font.family: "Outfit"
                font.pixelSize: island.s(24)
                font.weight: Font.Bold
                color: island.text
            }
            Item { Layout.fillWidth: true }
            
            // Clear Button
            Button {
                flat: true
                onClicked: island.collectedFiles.clear()
                contentItem: Text {
                    text: "󰆴"
                    font.pixelSize: island.s(24)
                    color: island.red
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }
                background: Rectangle {
                    color: parent.hovered ? Qt.rgba(island.red.r, island.red.g, island.red.b, 0.1) : "transparent"
                    radius: island.s(8)
                }
            }
        }

        ListView {
            id: fileList
            Layout.fillWidth: true
            Layout.fillHeight: true
            model: island.collectedFiles
            clip: true
            spacing: island.s(8)

            delegate: Rectangle {
                width: fileList.width
                height: island.s(60)
                color: island.surface0
                radius: island.s(12)
                border.width: 1
                border.color: island.surface1

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: island.s(12)
                    spacing: island.s(12)

                    // File Icon
                    Text {
                        text: {
                            let path = model.path.toLowerCase();
                            if (path.endsWith(".jpg") || path.endsWith(".png") || path.endsWith(".webp")) return "󰋩";
                            if (path.endsWith(".mp4") || path.endsWith(".mkv")) return "󰿚";
                            if (path.endsWith(".zip") || path.endsWith(".tar") || path.endsWith(".gz")) return "󰗄";
                            if (path.endsWith(".mp3") || path.endsWith(".flac") || path.endsWith(".wav")) return "󰝚";
                            return "󰈔";
                        }
                        font.pixelSize: island.s(28)
                        color: island.blue
                    }

                    ColumnLayout {
                        spacing: 0
                        Text {
                            text: model.name
                            font.family: "Outfit"
                            font.pixelSize: island.s(16)
                            font.weight: Font.Medium
                            color: island.text
                            elide: Text.ElideRight
                            Layout.fillWidth: true
                        }
                        Text {
                            text: model.path
                            font.family: "JetBrains Mono"
                            font.pixelSize: island.s(10)
                            color: island.subtext0
                            elide: Text.ElideMiddle
                            Layout.fillWidth: true
                        }
                    }

                    Item { Layout.fillWidth: true }

                    // Copy Path Button
                    Button {
                        flat: true
                        onClicked: {
                            island.copyToClipboard(model.path);
                            // Show some feedback?
                        }
                        contentItem: Text {
                            text: "󰆏"
                            font.pixelSize: island.s(20)
                            color: island.subtext0
                        }
                    }

                    // Remove Button
                    Button {
                        flat: true
                        onClicked: island.collectedFiles.remove(index)
                        contentItem: Text {
                            text: "󰅖"
                            font.pixelSize: island.s(20)
                            color: island.red
                        }
                    }
                }
            }
        }
        
        Text {
            text: island.collectedFiles.count === 0 ? "No files collected yet" : "Click to copy path, or drag out (coming soon)"
            font.family: "Outfit"
            font.pixelSize: island.s(12)
            color: island.surface2
            Layout.alignment: Qt.AlignHCenter
        }
    }
}
