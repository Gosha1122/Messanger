import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs

Rectangle {
    id: root
    width: 480
    height: 700
    color: "#ffffff"
    border.color: "#999999"
    border.width: 1

    property string filePath : ""
    property string messageType : "Text"

    //Типов сообщений будет много. Это первый - просто текст
    Component {
        id: text_content_comp
        Text {
            width: Math.min(implicitWidth, root.width * 0.6)
            text: msgData.text
            font.pixelSize: 13
            color: "#000000"
            wrapMode: Text.WordWrap
        }
    }

    //Файл
    Component {
        id: file_content_comp
        ColumnLayout{
            width: Math.min(implicitWidth, root.width * 0.65)
            RowLayout {
                spacing: 10
                width: Math.min(implicitWidth, root.width * 0.65)

                Rectangle {
                    Layout.preferredWidth: 42
                    Layout.preferredHeight: 42
                    radius: 8
                    color: {
                        switch (msgData.ext) {
                        case "PDF": return "#e53935"
                        case "ZIP": return "#fb8c00"
                        default:    return "#757575"
                        }
                    }

                    Text {
                        anchors.centerIn: parent
                        text: msgData.ext
                        color: "#ffffff"
                        font.bold: true
                        font.pixelSize: 11
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 2

                    Text {
                        Layout.fillWidth: true
                        text: msgData.fileName
                        font.bold: true
                        font.pixelSize: 13
                        color: "#000000"
                        elide: Text.ElideMiddle
                    }

                    Text {
                        text: msgData.fileSize
                        font.pixelSize: 11
                        color: "#666666"
                    }
                }
            }

            Text {
                width: Math.min(implicitWidth, root.width * 0.6)
                text: msgData.text
                font.pixelSize: 13
                color: "#000000"
                wrapMode: Text.WordWrap
                visible: msgData.text !== ""
            }
        }
    }

    //Картинка
    Component {
        id: image_content_comp
        ColumnLayout {
            spacing: 6
            property real maxImgWidth: root.width * 0.6
            width: img.implicitWidth > 0 ? Math.min(img.implicitWidth, maxImgWidth) : 200

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: {
                    if (img.implicitWidth > 0 && img.implicitHeight > 0) {
                        var ratio = img.implicitHeight / img.implicitWidth
                        return Math.min(width * ratio, 320)
                    }
                    return 150
                }
                radius: 8
                color: "#e0e0e0"
                clip: true

                Image {
                    id: img
                    anchors.fill: parent
                    source: msgData.imageUrl
                    fillMode: Image.PreserveAspectCrop
                    asynchronous: true
                    mipmap: true
                }

                BusyIndicator {
                    anchors.centerIn: parent
                    running: img.status === Image.Loading
                    visible: running
                }

                // По логике, по клику должно открываться полноразмерное фото
                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: {

                    }
                }
            }

            Text {
                visible: msgData.text !== ""
                Layout.fillWidth: true
                text: msgData.text
                font.pixelSize: 13
                color: "#000000"
                wrapMode: Text.WordWrap
            }
        }
    }

    FileDialog{
        id: file_open_dialog
        title: "Open file"
        onAccepted: {
            root.filePath = selectedFile
            console.log(selectedFile);
        }
    }

    function sendTextMessage() {
        var trimmed = message_input.text.trim()
        if (trimmed !== "") {
            var fileName = root.filePath.toString().split("/").pop()
            console.log(toString(fileHelper.fileSize(root.filePath)));
            chat_model.append({
                messageType: root.messageType,
                author: "Я",
                author_id: 1,
                is_me: true,
                time: Qt.formatTime(new Date(), "hh:mm"),
                text: message_input.text,
                fileName: fileName,
                fileSize: toString(fileHelper.fileSize(root.filePath)),
                ext: fileName.slice(fileName.lastIndexOf(".") + 1).toUpperCase(),
                imageUrl: root.filePath
            });
            chat_list.positionViewAtEnd();
        }
    }


    ColumnLayout {
        anchors.fill: parent
        spacing: 0


        Rectangle {
            id: top_panel
            Layout.fillWidth: true
            Layout.preferredHeight: 64
            color: "#f8f9fa"

            RowLayout {
                anchors.fill: parent
                anchors.margins: 12
                spacing: 12

                Rectangle {
                    id: image_rect
                    Layout.preferredWidth: 40
                    Layout.preferredHeight: 40
                    radius: 20
                    color: "#e0e0e0"
                    clip: true

                    Image {
                        anchors.fill: parent
                        anchors.margins: 2
                        source: "qrc:/resources/icons/smile_icon_2.png"
                        fillMode: Image.PreserveAspectFit
                        mipmap: true
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 2

                    Text {
                        id: name_text
                        text: "Friend 1"
                        font.bold: true
                        font.pixelSize: 14
                        color: "#000000"
                    }

                    Text {
                        id: status_text
                        text: "Online"
                        font.pixelSize: 12
                        color: "#4caf50"
                    }
                }
            }

            Rectangle {
                anchors.bottom: parent.bottom
                width: parent.width
                height: 1
                color: "#e0e0e0"
            }
        }


        ListView {
            id: chat_list
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            spacing: 12
            topMargin: 12
            bottomMargin: 12

            model: ListModel {
                id: chat_model
                ListElement { messageType: "Text"; author: "Андрей"; author_id: 6; is_me: false; time: "12:04"; text: "Мы заняли пятое место в матбоях."; fileName: ""; fileSize: ""; ext: ""; imageUrl: "" }
                ListElement { messageType: "Image"; author: "Андрей"; author_id: 6; is_me: false; time: "12:05"; text: "Фото с награждения (нажми, чтобы увеличить)"; fileName: ""; fileSize: ""; ext: ""; imageUrl: "qrc:/resources/icons/ace_icon.png" }
                ListElement { messageType: "File"; author: "Андрей"; author_id: 6; is_me: false; time: "12:07"; text: ""; fileName: "Техническое_задание_v2.pdf"; fileSize: "2.4 МБ"; ext: "PDF"; imageUrl: "" }
                ListElement { messageType: "Image"; author: "Я"; author_id: 1; is_me: true; time: "12:08"; text: ""; fileName: ""; fileSize: ""; ext: ""; imageUrl: "qrc:/resources/icons/smile_icon_2.png" }
                ListElement { messageType: "Text"; author: "Я"; author_id: 1; is_me: true; time: "12:09"; text: "Это очень круто! А это длинный текст, чтобы посмотреть, как он будет отображаться."; fileName: ""; fileSize: ""; ext: ""; imageUrl: "" }
            }
            delegate: Item {
                width: chat_list.width
                height: message_row.implicitHeight
                RowLayout {
                    id: message_row
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.margins: 16
                    spacing: 10
                    layoutDirection: model.is_me ? Qt.RightToLeft : Qt.LeftToRight
                    Image {
                        visible: !model.is_me
                        Layout.preferredWidth: 36
                        Layout.preferredHeight: 36
                        Layout.alignment: Qt.AlignTop
                        source: "qrc:/resources/icons/ace_icon.png"
                        mipmap: true
                        antialiasing: true
                    }
                    Rectangle {
                        Layout.preferredWidth: Math.max(header_row.implicitWidth, content_loader.implicitWidth) + 20
                        Layout.preferredHeight: bubble_col.implicitHeight + 16
                        radius: 12
                        color: model.is_me ? "#dcf8c6" : "#f1f0f0"
                        ColumnLayout {
                            id: bubble_col
                            anchors.fill: parent
                            anchors.margins: 8
                            spacing: 6
                            RowLayout {
                                id: header_row
                                spacing: 8
                                Text {
                                    visible: !model.is_me
                                    text: model.author
                                    font.bold: true
                                    font.pixelSize: 11
                                    color: "#2b5278"
                                }
                                Text {
                                    text: model.time
                                    font.pixelSize: 10
                                    color: "#888888"
                                }
                            }
                            Loader {
                                id: content_loader
                                property var msgData: model
                                sourceComponent: {
                                    switch (model.messageType) {
                                    case "Text":  return text_content_comp
                                    case "File":  return file_content_comp
                                    case "Image": return image_content_comp
                                    default:      return null
                                    }
                                }
                            }
                        }
                    }
                    Item { Layout.fillWidth: true }
                }
            }
        }

        Rectangle {
            id: rectangle_input
            Layout.fillWidth: true
            Layout.preferredHeight: Math.max(54, input_row.implicitHeight + 16)
            color: "#f8f9fa"
            Rectangle {
                anchors.top: parent.top
                width: parent.width
                height: 1
                color: "#e0e0e0"
            }
            RowLayout {
                id: input_row
                anchors.fill: parent
                anchors.margins: 8
                spacing: 8
                // Открытие системного окна выбора файла или фото
                Button {
                    id: file_button
                    text: "..."
                    flat: true
                    Layout.preferredWidth: 38
                    Layout.preferredHeight: 38
                    onClicked: function(mouse){
                        // files_menu.x = mouse.x
                        // files_menu.y = mouse.y
                        files_menu.open()
                    }

                    Menu{
                        id: files_menu
                        x: file_button.x
                        y: file_button.y - implicitHeight

                        MenuItem{
                            text: "Images"
                            onTriggered: {
                                file_open_dialog.nameFilters = ["Images (*.jpg *.png *.jpeg)"]
                                root.messageType = "Image"
                                file_open_dialog.open()
                            }
                        }

                        MenuItem{
                            text: "Other Files"
                            onTriggered: {
                                file_open_dialog.nameFilters = ["All Files (*.*)"]
                                root.messageType = "File"
                                file_open_dialog.open()
                            }
                        }
                    }
                }
                ScrollView {
                    Layout.fillWidth: true
                    Layout.maximumHeight: 100
                    TextArea {
                        id: message_input
                        placeholderText: "Введите сообщение..."
                        wrapMode: TextEdit.Wrap
                        font.pixelSize: 13
                        background: Rectangle {
                            color: "#ffffff"
                            radius: 16
                            border.color: "#cccccc"
                        }
                        Keys.onReturnPressed: function(event) {
                            //root.sendTextMessage()
                            if(event.modifiers !== Qt.ShiftModifier){
                                root.sendTextMessage();
                            }
                        }
                    }
                }
                Button {
                    text: ">"
                    Layout.preferredWidth: 38
                    Layout.preferredHeight: 38
                    onClicked: root.sendTextMessage()
                }
            }
        }
    }
}
