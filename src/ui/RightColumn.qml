import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

/*!
    \qmltype RightColumn
    \inqmlmodule MessangerUI
    \brief Правая боковая панель с информацией о текущем чате.


    Панель содержит выпадающий список с тремя вкладками, реализованными
    через внутренние шаблоны (\c Component) для \l StackView:
    \list
        \li \b{Media} (\a media_component) — сетка изображений GridView.
        \li \b{Files} (\a files_component) — список документов ListView.
        \li \b{Links} (\a links_component) — список ссылок ListView.
    \endlist
*/

/*!
    Пояснение к чему-то...

    \code
        MouseArea{
            anchors.fill: parent
            //lsjdkfjslfj
            onClicked: {
                rotate_arrow.rotation = rotate_arrow.rotation + 180;
                //rect_accord.height = (rect_accord.height === 0? 100: 0);
                rect_accord_animation.running = true;

            }
        }
    \endcode
*/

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
                        rotate_arrow_2.rotation += 180
                        rect_accord_2.expanded = !rect_accord_2.expanded
                    }

                }

            }
            Rectangle {
                id: rect_accord_2
                width: root.width - root.border.width * 2
                height: expanded ? 250 : 0
                clip: true // Скрывает содержимое, когда height === 0
                color: "#ffffff"

                property bool expanded: false
                property int currentTab: 0 // 0: Media, 1: Files, 2: Links

                Behavior on height {
                    NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
                }

                function selectTab(tabIndex) {
                    if (currentTab === tabIndex) return;
                    currentTab = tabIndex;

                    if (tabIndex === 0) stack.replace(media_component)
                    else if (tabIndex === 1) stack.replace(files_component)
                    else if (tabIndex === 2) stack.replace(links_component)
                }

                // Панель кнопок-вкладок
                Row {
                    id: buttons_row
                    spacing: 12
                    anchors.top: parent.top
                    anchors.topMargin: 10
                    anchors.left: parent.left
                    anchors.leftMargin: 20

                    Repeater {
                        model: ["Media", "Files", "Links"]
                        delegate: Rectangle {
                            height: 24
                            width: 60
                            radius: 12
                            color: rect_accord_2.currentTab === index ? "#66bbff" : "#dddddd"

                            Text {
                                text: modelData
                                font.family: "Montserrat Alternates"
                                font.bold: true
                                font.pixelSize: 11
                                anchors.centerIn: parent
                                color: rect_accord_2.currentTab === index ? "#ffffff" : "#333333"
                            }

                            MouseArea {
                                anchors.fill: parent
                                onClicked: rect_accord_2.selectTab(index)
                            }
                        }
                    }
                }

                // Контейнер для отображения вкладок
                StackView {
                    id: stack
                    anchors.top: buttons_row.bottom
                    anchors.topMargin: 12
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: 12
                    anchors.left: parent.left
                    anchors.right: parent.right
                    clip: true

                    initialItem: media_component
                }

                // Шаблоны вкладок (создаются только при показе)
                Component {
                    id: media_component
                    GridView {
                        id: media_view
                        leftMargin: 16
                        rightMargin: 16
                        cellWidth: (width - 32) / 3
                        cellHeight: cellWidth
                        clip: true

                        model: ListModel {
                            ListElement { imageUrl: "https://ya.self-promo.ru/images/portfolio/scratch.png#joomlaImage://local-images/portfolio/scratch.png?width=360&height=360"; fallbackColor: "#ffadad" }
                            ListElement { imageUrl: "https://ya.self-promo.ru/images/portfolio/krita.png#joomlaImage://local-images/portfolio/krita.png?width=360&height=360"; fallbackColor: "#ffd6a5" }
                            ListElement { imageUrl: "https://ya.self-promo.ru/images/portfolio/scratch.png#joomlaImage://local-images/portfolio/scratch.png?width=360&height=360"; fallbackColor: "#ffadad" }
                            ListElement { imageUrl: "https://ya.self-promo.ru/images/portfolio/krita.png#joomlaImage://local-images/portfolio/krita.png?width=360&height=360"; fallbackColor: "#ffd6a5" }
                            ListElement { imageUrl: "https://ya.self-promo.ru/images/portfolio/scratch.png#joomlaImage://local-images/portfolio/scratch.png?width=360&height=360"; fallbackColor: "#ffadad" }
                            ListElement { imageUrl: "https://ya.self-promo.ru/images/portfolio/krita.png#joomlaImage://local-images/portfolio/krita.png?width=360&height=360"; fallbackColor: "#ffd6a5" }
                        }

                        delegate: Item {
                            width: media_view.cellWidth
                            height: media_view.cellHeight

                            Rectangle {
                                anchors.fill: parent
                                anchors.margins: 3 // Отступы между плитками
                                radius: 6
                                color: model.fallbackColor
                                clip: true

                                Image {
                                    anchors.fill: parent
                                    source: model.imageUrl
                                    fillMode: Image.PreserveAspectCrop
                                    asynchronous: true
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: console.log("Открыть фото:", model.imageUrl)
                                }
                            }
                        }
                    }
                }

                Component {
                    id: files_component
                    ListView {
                        id: files_view
                        spacing: 8
                        leftMargin: 16
                        rightMargin: 16
                        clip: true

                        model: ListModel {
                            ListElement { fileName: "Техническое_задание_v2.pdf"; fileSize: "2.4 МБ"; ext: "PDF" }
                            ListElement { fileName: "Архив_макетов_ui.zip"; fileSize: "18.1 МБ"; ext: "ZIP" }
                            ListElement { fileName: "Отчет_за_квартал_финал.xlsx"; fileSize: "540 КБ"; ext: "XLS" }
                            ListElement { fileName: "Договор_поставки.docx"; fileSize: "1.1 МБ"; ext: "DOC" }
                        }

                        delegate: Rectangle {
                            width: files_view.width - 32
                            height: 44
                            radius: 8
                            color: fileMouseArea.containsMouse ? "#eef5fc" : "#f5f5f5"

                            Row {
                                anchors.fill: parent
                                anchors.margins: 6
                                spacing: 10

                                // Бейдж расширения файла
                                Rectangle {
                                    width: 32
                                    height: 32
                                    radius: 6
                                    color: "#66bbff"
                                    Text {
                                        anchors.centerIn: parent
                                        text: model.ext
                                        color: "#ffffff"
                                        font.bold: true
                                        font.pixelSize: 10
                                    }
                                }

                                // Название и размер
                                Column {
                                    width: parent.width - 42
                                    anchors.verticalCenter: parent.verticalCenter
                                    spacing: 2

                                    Text {
                                        width: parent.width
                                        text: model.fileName
                                        font.family: "Montserrat Alternates"
                                        font.bold: true
                                        font.pixelSize: 12
                                        color: "#222222"
                                        elide: Text.ElideRight // Обрезка с троеточием, если имя длинное
                                    }
                                    Text {
                                        text: model.fileSize
                                        font.pixelSize: 10
                                        color: "#777777"
                                    }
                                }
                            }

                            MouseArea {
                                id: fileMouseArea
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: console.log("Скачать файл:", model.fileName)
                            }
                        }
                    }
                }

                Component {
                    id: links_component
                    ListView {
                        id: links_view
                        spacing: 8
                        leftMargin: 16
                        rightMargin: 16
                        clip: true

                        model: ListModel {
                            ListElement { title: "Документация Qt 6 — StackView"; url: "https://qt.io" }
                            ListElement { title: "Репозиторий проекта на GitHub"; url: "https://github.com" }
                            ListElement { title: "Дизайн-система в Figma"; url: "https://figma.com" }
                        }

                        delegate: Rectangle {
                            width: links_view.width - 32
                            height: 46
                            radius: 8
                            color: linkMouseArea.containsMouse ? "#eef5fc" : "#f5f5f5"

                            Column {
                                anchors.fill: parent
                                anchors.margins: 8
                                spacing: 2

                                Text {
                                    width: parent.width
                                    text: model.title
                                    font.family: "Montserrat Alternates"
                                    font.bold: true
                                    font.pixelSize: 12
                                    color: "#222222"
                                    elide: Text.ElideRight
                                }
                                Text {
                                    width: parent.width
                                    text: model.url
                                    font.pixelSize: 11
                                    color: "#4499dd"
                                    elide: Text.ElideRight
                                }
                            }

                            MouseArea {
                                id: linkMouseArea
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: Qt.openUrlExternally(model.url)
                            }
                        }
                    }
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
