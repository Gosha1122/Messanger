import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

Rectangle {
    id: root
    color: "#ffffff"

    border.color: "#999999"
    //border.width: 1

    ColumnLayout{
        spacing: 0
        Rectangle{
            Layout.preferredHeight: 100
            Layout.preferredWidth: root.width
            color: "#aaaaaa"
            // Column{
            //     Rectangle{
            //         Image{

            //         }
            //     }
            //     Text{

            //     }
            //     Text{

            //     }
            // }
        }
        Column{
            Layout.fillHeight: true
            Layout.leftMargin: root.border.width
            Rectangle{
                width: root.width - root.border.width * 2
                height: 40
                //border.width: root.border.width
                //border.color: root.border.color
                Text{
                    text: "Customize chat";
                    font.family: "Montserrat Alternates"
                    font.bold: true
                    font.pixelSize: 14
                    anchors.left: parent.left
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.leftMargin: 20
                }
                Rectangle{
                    width: 15
                    height: 15
                    radius: 3
                    anchors.right: parent.right
                    anchors.rightMargin: 20
                    anchors.verticalCenter: parent.verticalCenter
                    color: "#aaaaaa"
                    Text{
                        id: rotate_arrow
                        text: "^"
                        anchors.centerIn: parent
                    }
                }


                MouseArea{
                    anchors.fill: parent
                    onClicked: {
                        rotate_arrow.rotation = rotate_arrow.rotation + 180;
                        //rect_accord.height = (rect_accord.height === 0? 100: 0);
                        rect_accord_animation.running = true;

                    }
                }

            }
            Rectangle{
                id: rect_accord
                width: root.width - root.border.width * 2
                height: 0
                Rectangle{
                    height: parent.height
                    width: parent.width
                    color: "#ffffff"
                }
                PropertyAnimation{
                    id: rect_accord_animation;
                    target: rect_accord;
                    property: "height";
                    to: (rect_accord.height === 0? 200: 0);
                    duration: 200;
                }

            }
            Rectangle{
                height: root.border.width
                width: root.width - root.border.width * 2
                color: root.border.color
            }

            Rectangle{
                width: root.width - root.border.width * 2
                height: 40
                //border.width: root.border.width
                //border.color: root.border.color
                Text{
                    text: "Customize chat";
                    font.family: "Montserrat Alternates"
                    font.bold: true
                    font.pixelSize: 14
                    anchors.left: parent.left
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.leftMargin: 20
                }
                Rectangle{
                    width: 15
                    height: 15
                    radius: 3
                    anchors.right: parent.right
                    anchors.rightMargin: 20
                    anchors.verticalCenter: parent.verticalCenter
                    color: "#aaaaaa"
                    Text{
                        id: rotate_arrow_2
                        text: "^"
                        anchors.centerIn: parent
                    }
                }


                MouseArea{
                    anchors.fill: parent
                    onClicked: {
                        rotate_arrow_2.rotation = rotate_arrow_2.rotation + 180;
                        //rect_accord.height = (rect_accord.height === 0? 100: 0);
                        rect_accord_animation_2.running = true;

                    }
                }

            }
            Rectangle{
                id: rect_accord_2
                width: root.width - root.border.width * 2
                height: 0
                Rectangle{
                    height: parent.height
                    width: parent.width
                    color: "#ffffff"
                }
                PropertyAnimation{
                    id: rect_accord_animation_2;
                    target: rect_accord_2;
                    property: "height";
                    to: (rect_accord_2.height === 0? 200: 0);
                    duration: 200;
                }

                function clicked_button(button){
                    links_button.color = "#dddddd";
                    files_button.color = "#dddddd";
                    media_button.color = "#dddddd";
                    links_text.color   = "#000000";
                    files_text.color   = "#000000";
                    media_text.color   = "#000000";
                    if(button === 0){
                        if(stack.index === 2){
                            stack.pop();
                            stack.pop();
                        }else if(stack.index === 1){
                            stack.pop();
                        }
                        media_button.color = "#66bbff";
                        media_text.color   = "#4499dd";
                    }else if(button === 1){
                        if(stack.index === 0){
                            stack.push(files_view);
                        }else if(stack.index === 2){
                            stack.pop();
                        }
                        files_button.color = "#66bbff";
                        files_text.color   = "#4499dd";
                    }else{
                        if(stack.index === 0){
                            stack.push(files_view);
                            stack.push(links_view);
                        }else if(stack.index === 1){
                            stack.push(links_view);
                        }
                        links_button.color = "#66bbff";
                        links_text.color   = "#4499dd";
                    }
                }

                Row{
                    id: buttons_row
                    spacing: 20
                    anchors.leftMargin: 20
                    anchors.left: parent.left
                    Rectangle{
                        id: media_button
                        height: 14
                        radius: 7
                        width: 52
                        color: "#66bbff"
                        Text{
                            id: media_text
                            text: "Media"
                            font.family: "Montserrat Alternates"
                            font.bold: true
                            font.pixelSize: 11
                            anchors.centerIn: parent
                            color: "#4499dd"
                        }
                        MouseArea{
                            anchors.fill: parent
                            onClicked:{
                                console.log("media_button cliked");
                                rect_accord_2.clicked_button(0);
                            }
                        }
                    }

                    Rectangle{
                        id: files_button
                        height: 14
                        radius: 7
                        width: 52
                        color: "#dddddd"
                        Text{
                            id: files_text
                            text: "Files"
                            font.family: "Montserrat Alternates"
                            font.bold: true
                            font.pixelSize: 11
                            anchors.centerIn: parent
                        }
                        MouseArea{
                            anchors.fill: parent
                            onClicked:{
                                console.log("files_button cliked");
                                rect_accord_2.clicked_button(1);
                            }
                        }
                    }

                    Rectangle{
                        id: links_button
                        height: 14
                        radius: 7
                        width: 52
                        color: "#dddddd"
                        Text{
                            id: links_text
                            text: "Links"
                            font.family: "Montserrat Alternates"
                            font.bold: true
                            font.pixelSize: 11
                            anchors.centerIn: parent
                        }
                        MouseArea{
                            anchors.fill: parent
                            onClicked:{
                                console.log("links_button cliked");
                                rect_accord_2.clicked_button(2);
                            }
                        }
                    }
                }

                StackView{
                    id: stack
                    anchors.centerIn: parent
                    width: parent.width
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: 20
                    anchors.top: buttons_row.bottom
                    anchors.topMargin: 20
                    initialItem: media_view
                }

                GridView{
                    id: media_view
                }

                ListView{
                    id: files_view
                }

                ListView{
                    id: links_view
                }
            }
            Rectangle{
                height: root.border.width
                width: root.width - root.border.width * 2
                color: root.border.color
            }

        }
    }
}
