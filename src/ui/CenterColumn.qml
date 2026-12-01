import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: root
    color: "#ffffff"

    border.color: "#999999"
    border.width: 1

    Component {
        id: text_delegate
        Rectangle{
            width: root.width
            height: 50
            color: "green"
            Rectangle{
                id: image_delegate_rect
                width: 50
                height: 50
                Image{
                    anchors.fill: parent
                    mipmap: true
                    source: "qrc:/resources/icons/ace_icon.png"
                    antialiasing: true
                }
            }
            Rectangle{
                id: name_panel
                height: 10
                width: 40
                anchors.left: image_delegate_rect.right
                anchors.top: parent.top
                color: "red"
                Text{
                    id: name_delegate_text
                    text: modelData.author
                    anchors.rightMargin: 5
                    color: "#000000"
                    font.bold: true
                    font.pixelSize: 10
                }
                Text{
                    id: time_delegate_text
                    anchors.left: name_delegate_text.right
                    text: modelData.time
                    color: "#aaaaaa"
                    font.pixelSize: 10
                }
            }
            Rectangle{
                height: 40
                width: 80
                color: "blue"
                anchors.top: name_panel.bottom
                anchors.left: image_delegate_rect.right
                Text{
                    width:parent.width
                    id: message_delegate_text
                    text: modelData.text
                    font.pixelSize: 12
                    color: "#000000"
                    wrapMode: Text.WordWrap
                }
            }
        }
    }

    ColumnLayout{
        spacing: 2
        anchors.fill: parent
        Rectangle {
            Layout.alignment: Qt.AlignCenter
            color: "red"
            Layout.fillWidth: true
            Layout.preferredHeight: 80

            id: top_panel
            border.color: "#999999"
            border.width: 1
            Rectangle{
                id: image_rect
                anchors.left: parent.left
                anchors.top: parent.top
                anchors.topMargin: 25
                anchors.leftMargin: 15
                anchors.rightMargin: 15
                anchors.bottomMargin: 15
                //color: "#aaaaaa"
                radius: 20
                width: 40
                height: 40
                //clip: true

                Image{
                    width: parent.width - 4
                    height: parent.height - 4
                    anchors.centerIn: parent
                    id: image
                    source: "qrc:/resources/icons/smile_icon_2.png"
                }
            }

            Rectangle{
                anchors.left: image_rect.right
                anchors.top: parent.top

                anchors.topMargin: 25
                anchors.leftMargin: 15
                anchors.rightMargin: 15
                anchors.bottomMargin: 15

                Text{
                    id: name_text
                    text: "Friend 1"
                }

                Text{
                    id: status_text
                    anchors.top: name_text.bottom
                    text: "Online"
                }
            }
        }

        Rectangle {
            Layout.alignment: Qt.AlignRight
            color: "green"
            Layout.fillWidth: true
            Layout.fillHeight: true

            ListView{
                id: chat_list
                spacing: 8
                leftMargin: 16
                rightMargin: 16
                clip: true
                anchors.fill: parent

                model: ListModel {
                    ListElement {messageType: "Text"; author: "Андрей"; author_id: 6; is_me: false; time: "12:04"; text: "Мы заняли пятое место в матбоях."}
                    ListElement {messageType: "Text"; author: "Арсений"; author_id: 7; is_me: false; time: "12:06"; text: "Что-нибудь говорю"}
                    // ListElement { fileName: "Техническое_задание_v2.pdf"; fileSize: "2.4 МБ"; ext: "PDF" }
                    // ListElement { fileName: "Архив_макетов_ui.zip"; fileSize: "18.1 МБ"; ext: "ZIP" }
                    // ListElement { fileName: "Отчет_за_квартал_финал.xlsx"; fileSize: "540 КБ"; ext: "XLS" }
                    // ListElement { fileName: "Договор_поставки.docx"; fileSize: "1.1 МБ"; ext: "DOC" }
                }



                delegate: Loader{
                    property var modelData: model
                    sourceComponent: {
                        if(!model.is_me){
                            switch (model.messageType) {
                            case "Text": return text_delegate
                                // case "message": return messageDelegate
                                // case "image": return imageDelegate
                            default: return null
                            }
                        }else{

                        }
                    }

                }
            }

        }

        Rectangle {
            Layout.alignment: Qt.AlignBottom
            color: "blue"
            Layout.fillWidth: true
            Layout.preferredHeight: 40

            id: rectangle_input
            Rectangle{

            }
            Rectangle{
                TextField{

                }
                Rectangle{

                }
            }
            Rectangle{

            }
        }
    }
}
