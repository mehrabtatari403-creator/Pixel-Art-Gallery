
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QVariantList>
#include <QStringList>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    // 24 x 24 integer array
    int art[24][24] = {};

    // Cupcake frosting
    for (int r = 5; r <= 10; r++)
    {
        for (int c = 7; c <= 16; c++)
        {
            art[r][c] = 4;
        }
    }

    // Rounded frosting top
    for (int c = 9; c <= 14; c++)
        art[4][c] = 4;

    // Frosting lower decoration
    for (int c = 6; c <= 17; c++)
        art[10][c] = 5;

    // Cupcake wrapper
    for (int r = 11; r <= 18; r++)
    {
        for (int c = 7; c <= 16; c++)
        {
            art[r][c] = 3;
        }
    }
    // Chocolate wrapper decorations
    art[13][10] = 1;
    art[13][13] = 1;
    art[14][10] = 1;
    art[14][13] = 1;

    // Wrapper stripes
    for (int r = 12; r <= 17; r++)
    {
        art[r][9] = 6;
        art[r][14] = 6;
    }

    // Cherry
    art[2][11] = 2;
    art[2][12] = 2;
    art[3][10] = 2;
    art[3][11] = 2;
    art[3][12] = 2;
    art[3][13] = 2;

    // Cherry stem
    art[1][12] = 8;
    art[2][13] = 8;

    // Colorful sprinkles
    art[6][9] = 7;
    art[6][14] = 3;
    art[7][12] = 2;
    art[8][8] = 6;
    art[8][15] = 7;
    art[9][11] = 8;
    art[9][14] = 2;

    // Decorative stars
    art[5][4] = 7;
    art[7][19] = 7;
    art[12][4] = 7;
    art[15][19] = 7;
    art[19][8] = 8;
    art[20][16] = 8;


    // Color names
    QStringList colorNames = {
        "Deep Space",
        "Chocolate",
        "Cherry Red",
        "Vanilla Cream",
        "Pink Frosting",
        "Strawberry",
        "Golden Yellow",
        "Sprinkle White",
        "Mint Green"
    };

    QStringList colorHexes = {
        "#111827",
        "#5C3025",
        "#E63946",
        "#F4A261",
        "#FF80AB",
        "#F8BBD0",
        "#FACC15",
        "#F8FAFC",
        "#34D399"
    };

    // Dynamic pixel counting
    int counts[9] = {0};

    QVariantList pixelRows;
    QVariantList pixelCounts;

    for (int r = 0; r < 24; r++)
    {
        QVariantList row;

        for (int c = 0; c < 24; c++)
        {
            int color = art[r][c];

            counts[color]++;
            row.append(color);
        }

        pixelRows.append(QVariant::fromValue(row));
    }

    int colorsUsed = 0;

    for (int i = 0; i < 9; i++)
    {
        pixelCounts.append(counts[i]);

        if (counts[i] > 0)
            colorsUsed++;
    }

    int totalCells = 24 * 24;
    int artworkPixels = totalCells - counts[0];

    // Qt GUI
    QQmlApplicationEngine engine;

    engine.rootContext()->setContextProperty("pixelData", pixelRows);
    engine.rootContext()->setContextProperty("colorNames", colorNames);
    engine.rootContext()->setContextProperty("colorHexes", colorHexes);
    engine.rootContext()->setContextProperty("pixelCounts", pixelCounts);
    engine.rootContext()->setContextProperty("totalCells", totalCells);
    engine.rootContext()->setContextProperty("artworkPixels", artworkPixels);
    engine.rootContext()->setContextProperty("colorsUsed", colorsUsed);

    engine.rootContext()->setContextProperty("artTitle", "CUPCAKE");
    engine.rootContext()->setContextProperty("artTheme", "Bakery - Pixel Art");

    engine.rootContext()->setContextProperty("studentName", "Mehrab Nazir Tatari");
    engine.rootContext()->setContextProperty("rollNumber", "260201035");
    engine.rootContext()->setContextProperty("section", "BSCS-07-B");

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    engine.loadFromModule("untitlePixelArtGallery", "Main");

    return app.exec();
}
