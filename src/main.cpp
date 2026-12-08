#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQuickStyle>
#include <QQmlContext>
#include "backend/simplemodel.h"
#include "backend/networkmanager.h"
#include "filehelper.h"
#include <QJsonObject>
#include <QFontDatabase>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQuickStyle::setStyle("Basic");

    SimpleModel chatModel;
    NetworkManager networkManager;
    FileHelper helper;


    QObject::connect(&networkManager, &NetworkManager::chatsLoaded,
                     &chatModel, &SimpleModel::parseNetworkChats);

    QFontDatabase::addApplicationFont(":/resources/fonts/Jost-Italic-VariableFont_wght.ttf");
    QFontDatabase::addApplicationFont(":/resources/fonts/Jost-VariableFont_wght.ttf");
    QFontDatabase::addApplicationFont(":/resources/fonts/MontserratAlternates-Regular.ttf");
    QFontDatabase::addApplicationFont(":/resources/fonts/JosefinSans-VariableFont_wght.ttf");
    QFont font("Josefin Sans", 12);
    QGuiApplication::setFont(font);

    //qmlRegisterType<SimpleModel>("Messanger", 1, 0, "SimpleModel");
    QQmlApplicationEngine engine;

    engine.rootContext()->setContextProperty("myChatModel", &chatModel);
    engine.rootContext()->setContextProperty("fileHelper", &helper);

    QJsonObject json;
    json["action"] = "get_chat_list";
    json["id"] = "12345";
    networkManager.send(json);

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("Messanger", "Main");

    return app.exec();
}
