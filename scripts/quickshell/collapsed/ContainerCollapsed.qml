import QtQuick
import QtQuick.Layouts

Item {
    id: root
    property var island
    width: island.s(220)
    height: island.s(48)

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: island.s(16)
        anchors.rightMargin: island.s(16)
        spacing: island.s(8)

        // Blue dot indicator
        Rectangle {
            width: island.s(8)
            height: island.s(8)
            radius: 4
            color: island.blue
            
            SequentialAnimation on opacity {
                loops: Animation.Infinite
                NumberAnimation { from: 0.4; to: 1.0; duration: 1000; easing.type: Easing.InOutQuad }
                NumberAnimation { from: 1.0; to: 0.4; duration: 1000; easing.type: Easing.InOutQuad }
            }
        }

        Text {
            text: island.collectedFiles.count + (island.collectedFiles.count === 1 ? " File" : " Files")
            font.family: "Outfit"
            font.pixelSize: island.s(16)
            font.weight: Font.Bold
            color: island.text
        }

        Item { Layout.fillWidth: true }

        Text {
            text: "󰄲"
            font.pixelSize: island.s(20)
            color: island.blue
            opacity: 0.8
        }
    }
}
