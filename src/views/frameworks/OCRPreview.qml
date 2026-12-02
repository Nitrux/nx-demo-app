import QtQuick
import org.mauikit.imagetools as IT

IT.OCRPage
{
    property url imageUrl
    url: decodeURIComponent(String(imageUrl).replace("file://", ""))
}
