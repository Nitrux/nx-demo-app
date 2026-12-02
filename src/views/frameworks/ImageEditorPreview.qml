import QtQuick
import org.mauikit.imagetools.editor as Editor
import org.mauikit.filebrowsing as FB

Editor.ImageEditor
{
    id: control
    property url imageUrl
    url: imageUrl
    onSaveAsRequested: savePicker.open()
    FB.FileDialog
    {
        id: savePicker
        mode: FB.FileDialog.Save
        singleSelection: true
        onUrlsSelected: (urls) =>
        {
            if (urls.length && control.editor.saveAs(urls[0]))
                control.savedAs(String(urls[0]))
            close()
        }
    }
}
