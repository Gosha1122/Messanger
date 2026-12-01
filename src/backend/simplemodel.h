#ifndef SIMPLEMODEL_H
#define SIMPLEMODEL_H

#include <QObject>
#include <QAbstractListModel>
#include <QtQml/qqml.h>
#include <QJsonObject>
#include <QJsonDocument>
#include <QJsonValue>
#include <QJsonArray>

struct ChatData{
    QString id;
    QString name;
    QString lastMessage;
    bool isOnline = false;
    bool isCurrent = false;
};

class SimpleModel : public QAbstractListModel
{
    Q_OBJECT
    //QML_ELEMENT
public:
    enum CahtRoles{
        IdRole = Qt::UserRole + 1,
        NameRole,
        MessageRole,
        OnlineRole,
        CurrentRole
    };

    explicit SimpleModel(QObject* parent = nullptr);

    int rowCount(const QModelIndex& parent = QModelIndex()) const override;

    QVariant data(const QModelIndex& index, int role = Qt::DisplayRole) const override;

    QHash<int, QByteArray> roleNames() const override;

    Q_INVOKABLE void addChat(const QString& id, const QString& name, const QString& message, const bool isOnline);

    Q_INVOKABLE void removeChat(int index);

    Q_INVOKABLE void updateLastMessage(const QString& chat_id, const QString& new_message);

    Q_INVOKABLE void setCurrentChat(QString new_current_id);
public slots:
    void parseNetworkChats(const QJsonDocument &chatsDocument);
private:
    QVector<ChatData> m_chat;
    QString m_id_current;
};

#endif // SIMPLEMODEL_H
