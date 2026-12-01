import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
//import Qt5Compat.GraphicalEffects
//import QtGraphicalEffects 1.0

Rectangle {
    id: root
    color: "#ffffff"

    border.color: "#999999"
    border.width: 1

    Rectangle{
        id: rect_chat_text
        color: parent.color
        height: 30

        anchors.left: root.left
        anchors.top: root.top
        anchors.margins: 15

        Text{
            anchors.fill: parent
            //anchors.margins: 10
            text: "Chats"
            font.pixelSize: 20
            font.bold: true
            color: "black"
        }

    }

    Button{
        id: settings_button

        height: 30
        width: 30
        anchors.right: root.right
        anchors.top: root.top
        anchors.margins: 15
        // text: "S"
        // font.pixelSize: 20


        icon.source: "qrc:/resources/icons/settings_icon.png"
        icon.width: 15
        icon.height: 15

        background: Rectangle{
            anchors.fill: parent
            color: root.color
        }
    }

    TextField{
        id: search_lines

        height: 45

        anchors.left: root.left
        anchors.right: root.right
        anchors.top: rect_chat_text.bottom
        //anchors.bottom: chat_list_view.top
        anchors.margins: 20

        placeholderText: "Search Messenger..."
        leftPadding: 10
        rightPadding: 10
        font.pixelSize: 12
        selectByMouse: true
        color: "#cccccc"

        background: Rectangle{
            implicitHeight: 45
            radius: 8
            //border.color: (search_lines.activeFocus ? "#bbbbbb" : "#aaaaaa")
            //border.width: (search_lines.activeFocus ? 2 : 1)
            color: "#fafafa"
            Behavior on border.color {
                ColorAnimation {
                    duration: 100
                }
            }
        }
    }

    ListView{
        id: chat_list_view
        anchors.left: root.left
        anchors.right: root.right
        anchors.top: search_lines.bottom
        anchors.bottom: root.bottom
        //anchors.fill: parent
        anchors.margins: 10
        spacing: 8
        clip: true

        model: myChatModel

        delegate: ItemDelegate{
            width: chat_list_view.width
            height: 60
            onClicked: {
                chat_list_view.model.setCurrentChat(model.chatId);
                console.log("Clicked chat, id:", model.chatId);
            }

            contentItem: Rectangle{
                anchors.fill: parent
                color: (!model.isCurrent? "#ffffff": "#555555");
                radius: 10
                RowLayout{
                    anchors.fill: parent
                    spacing: 10
                    anchors.leftMargin: 10
                    anchors.rightMargin: 10

                    Rectangle{
                        id: image_rect

                        //color: "#aaaaaa"
                        radius: 20
                        width: 40
                        height: 40
                        clip: false

                        Image{
                            anchors.fill: parent
                            // width: parent.width - 4
                            // height: parent.height - 4
                            //anchors.centerIn: parent
                            id: image
                            //smooth: true
                            mipmap: true
                            source: "qrc:/resources/icons/ace_icon.png"
                            antialiasing: true
                        }

                        Rectangle{
                            x: 1.7 * image_rect.width / 2
                            y: 0.3 * image_rect.height / 2
                            width: 8
                            height: 8
                            radius: 4
                            color: (model.isOnline? "green": "#dddddd")
                        }
                    }

                    ColumnLayout{
                        Layout.fillWidth: true
                        spacing:4

                        Text{
                            text: model.chatName
                            elide: Text.ElideRight
                            font.family: "Montserrat Alternates"
                            font.bold: true
                            font.pixelSize: 14
                            Layout.fillWidth: true
                            color: (model.isCurrent? "#ffffff": "#000000")
                        }

                        Text{
                            text: model.lastMessage
                            font.family: "Montserrat Alternates"
                            color: "#bbbbbb"
                            font.pixelSize: 14
                            Layout.fillWidth: true
                            renderType: Text.NativeRendering
                            font.weight: Font.Normal
                            antialiasing: true
                        }
                    }

                }
            }
        }



    }
    Button{
        id: add_button
        text: "Add Chat"
        anchors.bottom: parent.bottom
        onClicked: {
            chat_list_view.model.addChat("chat_3", "friend_3", "Hell");
        }
    }

    Button{
        text: "Update Chat"
        anchors.bottom: parent.bottom
        anchors.left: add_button.right
        onClicked: {
            chat_list_view.model.updateLastMessage("chat_3", "Hello, World!");
        }
    }
}
