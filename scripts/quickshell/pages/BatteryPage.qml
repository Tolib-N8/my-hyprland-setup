import QtQuick
import QtQuick.Layouts

Item {
    id: root
    property var island

    ColumnLayout {
        anchors.centerIn: parent
        spacing: island.s(8)

        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: island.s(16)

            Text {
                text: island.batteryStatus === "Charging" ? "󰂄" : (island.batteryPercent <= 20 ? "󰂃" : "󰁹")
                font.family: "Iosevka Nerd Font"
                font.pixelSize: island.s(42)
                color: island.batteryStatus === "Charging" ? island.green : (island.batteryPercent <= 20 ? island.red : island.text)
                Behavior on color { ColorAnimation { duration: 300 } }
            }

            Text {
                text: island.batteryPercent + "%"
                font.family: "JetBrains Mono"
                font.weight: Font.Black
                font.pixelSize: island.s(38)
                color: island.text
            }
        }

        Text {
            Layout.alignment: Qt.AlignHCenter
            text: {
                if (island.batteryStatus === "Charging") return "Зарядка подключена";
                if (island.batteryStatus === "Discharging" && island.batteryPercent <= 20) return "Низкий заряд батареи!";
                if (island.batteryStatus === "Discharging") return "Отключено от сети";
                return island.batteryStatus;
            }
            font.family: "JetBrains Mono"
            font.weight: Font.Bold
            font.pixelSize: island.s(15)
            color: island.batteryStatus === "Charging" ? island.green : (island.batteryPercent <= 20 ? island.red : island.subtext0)
            Behavior on color { ColorAnimation { duration: 300 } }
        }
    }
}
