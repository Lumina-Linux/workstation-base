import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import calamares.slideshow 1.0

ColumnLayout {
    id: welcomeView
    spacing: 30
    anchors.centerIn: parent

    Image {
        id: logoLumina
        source: "file:///etc/calamares/branding/lumina/logo.svg"
        sourceSize.width: 150
        sourceSize.height: 150
        Layout.alignment: Qt.AlignHCenter
        fillMode: Image.PreserveAspectFit
    }

    Item {
        Layout.preferredHeight: 15
    }

    BusyIndicator {
        id: loadingIndicator
        running: true
        Layout.alignment: Qt.AlignHCenter
    }
}
