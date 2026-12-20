import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import factorize

ApplicationWindow {
    id: window
    width: 480
    height: 200
    visible: true
    title: "素因数分解"
    color: "#1d2433"

    Factorizer {
        id: factorizer
    }

    ColumnLayout {
        anchors.centerIn: parent
        spacing: 16

        SpinBox {
            Layout.alignment: Qt.AlignHCenter
            from: 2
            to: 2147483647
            value: 2026
            editable: true
            onValueChanged: factorizer.factorize(value)
            Component.onCompleted: factorizer.factorize(value)
        }
        Row {
            Layout.alignment: Qt.AlignHCenter
            Layout.preferredHeight: 48
            spacing: 8
            scale: Math.min(1, (window.width - 16) / width)

            Repeater {
                model: factorizer.factors

                Rectangle {
                    width: prime.width + 24
                    height: 48
                    radius: 8
                    color: Qt.hsla(modelData * 0.4142 % 1, 0.6, 0.5)
                    scale: 0

                    Label {
                        id: prime
                        anchors.centerIn: parent
                        text: modelData
                        color: "white"
                        font.pixelSize: 24
                    }
                    SequentialAnimation on scale {
                        PauseAnimation { duration: index * 100 }
                        NumberAnimation { to: 1; easing.type: Easing.OutBack }
                    }
                }
            }
        }
        Label {
            Layout.alignment: Qt.AlignHCenter
            text: factorizer.factors.length === 1 ? "素数です！" : ""
            color: "white"
        }
    }
}
