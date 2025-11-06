#ifndef ASYNCSERVICE_H
#define ASYNCSERVICE_H

#include <QObject>
#include <QFuture>
#include <QtConcurrent>

class AsyncService : public QObject
{
    Q_OBJECT
    Q_PROPERTY(bool isProcessing READ isProcessing NOTIFY isProcessingChanged)
    
public:
    explicit AsyncService(QObject *parent = nullptr);
    
    bool isProcessing() const { return m_isProcessing; }
    
    Q_INVOKABLE void simulateAsyncOperation();
    Q_INVOKABLE QFuture<QString> processDataAsync(const QString &input);
    
signals:
    void operationCompleted(const QString &result);
    void isProcessingChanged();
    void errorOccurred(const QString &message);
    
private:
    bool m_isProcessing = false;
    void setIsProcessing(bool processing);
};

#endif // ASYNCSERVICE_H