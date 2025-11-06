#ifndef BACKEND_H
#define BACKEND_H

#include <QObject>
#include <QString>
#include <QTimer>

class Backend : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString message READ message NOTIFY messageChanged)
    Q_PROPERTY(int counter READ counter NOTIFY counterChanged)

public:
    explicit Backend(QObject *parent = nullptr);

    QString message() const;
    int counter() const;

    Q_INVOKABLE void performAction(const QString &actionName);
    Q_INVOKABLE QString getUserData() const;

signals:
    void messageChanged();
    void counterChanged();
    void dataReady(const QString &data, int value);

private slots:
    void updateMessage();

private:
    QString m_message;
    int m_counter = 0;
    QTimer *m_timer;
};

#endif // BACKEND_H