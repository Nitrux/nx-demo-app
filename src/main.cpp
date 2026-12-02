/*
 * SPDX-License-Identifier: BSD-3-Clause
 * Copyright 2026 Nitrux Latinoamericana S.C.
 */

#include <cstdlib>

#include <QCoreApplication>
#include <QDate>
#include <QApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QQuickStyle>
#include <QSurfaceFormat>
#include <QUrl>

#include <MauiKit4/Core/mauiapp.h>
#include <KAboutData>
#include <KLocalizedQmlContext>
#include <KLocalizedString>

int main(int argc, char *argv[])
{
    KLocalizedString::setApplicationDomain("mauikit-demo");

    QSurfaceFormat format;
    format.setAlphaBufferSize(8);
    QSurfaceFormat::setDefaultFormat(format);

    QApplication application(argc, argv);
    application.setApplicationName(QStringLiteral("mauikit-demo"));
    application.setOrganizationName(QStringLiteral("Nitrux"));
    application.setApplicationDisplayName(QStringLiteral("MauiKit Demo"));

    qputenv("QML_DISABLE_DISK_CACHE", "1");

    KAboutData about(QStringLiteral("mauikit-demo"),
                     application.applicationDisplayName(),
                     QStringLiteral(MAUIKIT_DEMO_VERSION),
                     i18n("A MauiKit demo app."),
                     KAboutLicense::BSD_3_Clause,
                     i18n("© %1 Made by Nitrux | Built with MauiKit", QString::number(QDate::currentDate().year())),
                     QString::fromUtf8(GIT_BRANCH) + QStringLiteral("/") + QString::fromUtf8(GIT_COMMIT_HASH));
    about.setOrganizationDomain(QByteArrayLiteral("nxos.org"));
    about.setDesktopFileName(QStringLiteral("org.nxos.mauikit-demo"));
    KAboutData::setApplicationData(about);
    application.setDesktopFileName(QStringLiteral("org.nxos.mauikit-demo"));
    application.setOrganizationName(QStringLiteral("Nitrux"));

    MauiApp::instance()->setIconName(QStringLiteral("applications-graphics"));

    const QString styleOverride = qEnvironmentVariable("MAUIKIT_DEMO_STYLE");
    if (!styleOverride.isEmpty())
        QQuickStyle::setStyle(styleOverride);

    QQmlApplicationEngine engine;
    engine.rootContext()->setContextObject(new KLocalizedQmlContext(&engine));
    engine.rootContext()->setContextProperty(QStringLiteral("globalQmlEngine"), &engine);
    const QUrl url(QStringLiteral("qrc:/mauikit-demo/main.qml"));

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreated,
        &application,
        [url](QObject *object, const QUrl &objectUrl) {
            if (!object && objectUrl == url)
                QCoreApplication::exit(EXIT_FAILURE);
        },
        Qt::QueuedConnection);

    engine.load(url);

    if (engine.rootObjects().isEmpty())
        return EXIT_FAILURE;

    return application.exec();
}
