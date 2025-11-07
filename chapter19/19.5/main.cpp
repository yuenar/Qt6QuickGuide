#include <QApplication>
#include "mainwindow.h"

int main(int argc, char *argv[])
{
    QApplication app(argc, argv);
    
    app.setApplicationName("Qt6 Media Player");
    app.setApplicationVersion("1.0");
    app.setOrganizationName("Qt6 Migration Demo");
    
    MainWindow window;
    window.resize(800, 600);
    window.show();
    
    return app.exec();
}