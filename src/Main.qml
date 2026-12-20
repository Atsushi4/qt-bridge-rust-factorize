import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import factorize

ApplicationWindow {
    width: 320
    height: 120
    visible: true
    title: "素因数分解"

    Factorizer {
        id: factorizer
    }

    ColumnLayout {
        anchors.centerIn: parent

        SpinBox {
            from: 2
            to: 2147483647
            editable: true
            onValueChanged: factorizer.factorize(value)
        }
        Label {
            text: factorizer.result
        }
    }
}
