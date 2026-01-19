import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    visible: true
    width: 360
    height: 640
    title: "Calculator Mobile"

    property string displayText: "0"
    property real firstNumber: 0
    property string operation: ""
    property bool isTypingSecondNumber: false

    ColumnLayout {
        anchors.fill: parent
        spacing: 2

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 120
            color: "#f4f4f4"
            Text {
                text: displayText
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                anchors.margins: 20
                font.pixelSize: 48
                color: "#333"
            }
        }
        GridLayout {
            columns: 4
            Layout.fillWidth: true
            Layout.fillHeight: true
            rowSpacing: 1
            columnSpacing: 1


            Repeater {
                model: ["7", "8", "9", "/", "4", "5", "6", "*", "1", "2", "3", "-", "C", "0", "=", "+"]
                Button {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    text: modelData

                    onClicked: {
                        if (modelData >= "0" && modelData <= "9") {
                            if (displayText === "0" || isTypingSecondNumber) {
                                displayText = modelData;
                                isTypingSecondNumber = false;
                            } else {
                                displayText += modelData;
                            }
                        } else if (modelData === "C") {
                            displayText = "0";
                            firstNumber = 0;
                            operation = "";
                        } else if (modelData === "=") {
                            calculate();
                        } else {
                            firstNumber = parseFloat(displayText);
                            operation = modelData;
                            isTypingSecondNumber = true;
                        }
                    }
                }
            }
        }
    }

    function calculate() {
        let second = parseFloat(displayText);
        let result = 0;
        if (operation === "+") result = firstNumber + second;
        else if (operation === "-") result = firstNumber - second;
        else if (operation === "*") result = firstNumber * second;
        else if (operation === "/") result = second !== 0 ? firstNumber / second : "Error";

        displayText = result.toString();
        isTypingSecondNumber = false;
    }
}
