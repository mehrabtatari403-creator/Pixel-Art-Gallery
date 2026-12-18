
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window

    visible: true
    width: 1200
    height: 760
    minimumWidth: 950
    minimumHeight: 650

    title: "Pixel Art Gallery Card"

    color: "#080D1B"

    property color panelColor: "#172235"
    property color borderColor: "#526783"
    property color textColor: "#F1F5F9"
    property color mutedColor: "#A9BAD0"

    Rectangle {
        anchors.fill: parent
        anchors.margins: 16

        color: "#0D1628"
        border.color: window.borderColor
        border.width: 2

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 16
            spacing: 12

            // BOX 1: HEADER
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 95

                color: window.panelColor
                border.color: window.borderColor
                border.width: 1

                Column {
                    anchors.centerIn: parent
                    spacing: 8

                    Text {
                        text: artTitle
                        color: window.textColor
                        font.pixelSize: 30
                        font.bold: true
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Text {
                        text: "THEME: " + artTheme + " | 24 x 24 PIXEL ART"
                        color: "#38BDF8"
                        font.pixelSize: 15
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                }
            }

            // MIDDLE SECTION
            RowLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                spacing: 12

                // BOX 2: PIXEL ART CANVAS
                Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredWidth: 650

                    color: window.panelColor
                    border.color: window.borderColor
                    border.width: 1

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 8

                        Text {
                            text: "24 x 24 PIXEL ART CANVAS"
                            color: window.textColor
                            font.pixelSize: 18
                            font.bold: true
                            Layout.alignment: Qt.AlignHCenter
                        }

                        Item {
                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            property real cellSize:
                                Math.min(
                                    (width - 20) / 24,
                                    (height - 20) / 24
                                )

                            Rectangle {
                                width: parent.cellSize * 24
                                height: parent.cellSize * 24

                                anchors.centerIn: parent

                                color: "#111827"
                                border.color: "#718096"
                                border.width: 2

                                Grid {
                                    anchors.fill: parent
                                    columns: 24
                                    spacing: 0

                                    Repeater {
                                        model: 576

                                        Rectangle {
                                            width: parent.width / 24
                                            height: parent.height / 24

                                            color: colorHexes[
                                                pixelData[Math.floor(index / 24)][index % 24]
                                            ]

                                            border.width: 0.5
                                            border.color: "#526078"
                                        }
                                    }
                                }
                            }
                        }
                    }
                }

                // BOX 3: COLOR LEGEND AND STATISTICS
                Rectangle {
                    Layout.preferredWidth: 390
                    Layout.fillHeight: true

                    color: window.panelColor
                    border.color: window.borderColor
                    border.width: 1

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 14
                        spacing: 10

                        Text {
                            text: "COLOR LEGEND"
                            color: window.textColor
                            font.pixelSize: 20
                            font.bold: true
                        }

                        Repeater {
                            model: 9

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 8

                                Rectangle {
                                    width: 22
                                    height: 22
                                    color: colorHexes[index]
                                    border.color: "#AAB6C8"
                                    border.width: 1
                                }

                                Text {
                                    Layout.fillWidth: true
                                    text: index + " - " + colorNames[index]
                                    color: window.textColor
                                    font.pixelSize: 13
                                }

                                Text {
                                    text: pixelCounts[index] + " px"
                                    color: "#38BDF8"
                                    font.pixelSize: 13
                                    font.bold: true
                                }
                            }
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            height: 1
                            color: window.borderColor
                        }

                        Text {
                            text: "ARTWORK STATISTICS"
                            color: window.textColor
                            font.pixelSize: 17
                            font.bold: true
                        }

                        Text {
                            text: "Total Grid Cells: " + totalCells
                            color: window.mutedColor
                            font.pixelSize: 14
                        }

                        Text {
                            text: "Artwork Pixels: " + artworkPixels
                            color: window.mutedColor
                            font.pixelSize: 14
                        }

                        Text {
                            text: "Colors Used: " + colorsUsed
                            color: window.mutedColor
                            font.pixelSize: 14
                        }

                        Item {
                            Layout.fillHeight: true
                        }
                    }
                }
            }

            // BOX 4: FOOTER
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 75

                color: window.panelColor
                border.color: window.borderColor
                border.width: 1

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 8

                    Text {
                        Layout.fillWidth: true
                        text: "Student: " + studentName
                        color: window.textColor
                        font.pixelSize: 14
                    }

                    Text {
                        Layout.fillWidth: true
                        text: "Roll No: " + rollNumber
                        color: window.textColor
                        font.pixelSize: 14
                        horizontalAlignment: Text.AlignHCenter
                    }

                    Text {
                        Layout.fillWidth: true
                        text: "Section: " + section
                        color: window.textColor
                        font.pixelSize: 14
                        horizontalAlignment: Text.AlignRight
                    }

                    Text {
                        text: "CARD #001"
                        color: "#38BDF8"
                        font.bold: true
                        font.pixelSize: 14
                    }
                }
            }
        }
    }
}
