#include "asyncservice.h"
#include <QThread>
#include <QDebug>

AsyncService::AsyncService(QObject *parent) : QObject(parent) {}

void AsyncService::setIsProcessing(bool processing)
{
    if (m_isProcessing != processing) {
        m_isProcessing = processing;
        emit isProcessingChanged();
    }
}

void AsyncService::simulateAsyncOperation()
{
    setIsProcessing(true);
    
    QtConcurrent::run([this]() {
        qDebug() << "Async operation started in thread:" << QThread::currentThreadId();
        
        try {
            // 模拟耗时操作
            QThread::sleep(2);
            
            // 完成操作
            emit operationCompleted("Async operation completed successfully");
            
        } catch (const std::exception &e) {
            emit errorOccurred(QString("Async operation failed: %1").arg(e.what()));
        }
        
        setIsProcessing(false);
    });
}

QFuture<QString> AsyncService::processDataAsync(const QString &input)
{
    return QtConcurrent::run([input]() -> QString {
        qDebug() << "Processing data:" << input;
        QThread::sleep(1); // 模拟处理时间
        
        if (input.isEmpty()) {
            throw std::runtime_error("Input cannot be empty");
        }
        
        return QString("Processed: %1").arg(input.toUpper());
    });
}