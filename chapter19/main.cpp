// Copyright (C) 2023 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR BSD-3-Clause

#include <QGuiApplication>
#include <QQuickView>
#include <QQuickWindow>
#include <QSGRendererInterface>
#include "rhitextureitem.h"

int main(int argc, char **argv)
{
    QGuiApplication app(argc, argv);
QQuickWindow::setGraphicsApi(QSGRendererInterface::GraphicsApi::Unknown); // Auto-detect
    QQuickView view;
    view.setResizeMode(QQuickView::SizeRootObjectToView);
    view.setSource(QUrl("qrc:///main.qml"));



    QObject::connect(&view, &QQuickWindow::sceneGraphInitialized, [&]() {
        qDebug() << "Scene Graph Initialized";
        qDebug() << "RHI Backend:" << view.rendererInterface()->graphicsApi();

        switch (view.rendererInterface()->graphicsApi()) {
        case QSGRendererInterface::OpenGL:
            qDebug() << "Using OpenGL backend";
            break;
        case QSGRendererInterface::Vulkan:
            qDebug() << "Using Vulkan backend";
            break;
        case QSGRendererInterface::Direct3D11:
            qDebug() << "Using Direct3D 11 backend";
            break;
        case QSGRendererInterface::Metal:
            qDebug() << "Using Metal backend";
            break;
        default:
            qDebug() << "Using unknown/software backend";
            break;
        }
    });

    // Set window properties
    view.setTitle("Qt6 Drawing Canvas - RHI Compatible");

    view.show();




    return QGuiApplication::exec();
}
