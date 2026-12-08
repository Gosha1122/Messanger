#ifndef FILEHELPER_H
#define FILEHELPER_H

#include <QObject>
#include <QFileInfo>
#include <QUrl>

class FileHelper: public QObject{
    Q_OBJECT
public:
    FileHelper(QObject* parent = nullptr):QObject(parent){}
    Q_INVOKABLE qint64 fileSize(const QUrl& url){
        QString path = url.toLocalFile();
        QFileInfo info(path);
        return (info.exists() && info.isFile()) ? info.size(): -1;
    }
};

#endif // FILEHELPER_H
