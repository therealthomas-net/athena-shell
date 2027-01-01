import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Widgets
import QtQuick
import QtQuick.Controls

Item {
  id: appLauncher
  implicitWidth: 500
  implicitHeight: 420

  // The signal allowing the visibility to be changed within the shell.qml
  signal closeRequested()

  // Gets a list of applications on your pc from ~/.local/share/applications and /usr/local/share/applications
  // this also sorts alphabetically based on contents of search bar
  property var appList: DesktopEntries.applications.values.filter(app => app.name.toLowerCase().includes(appSearch.text.toLowerCase())).sort((a, b) => a.name.localeCompare(b.name))

  function launchApp(app) {
    app.execute()
    closeRequested() 
  }

  function resetSearch() {
    appSearch.forceActiveFocus()
  }

  Rectangle {
    anchors.fill: parent
    radius: 20
    color: "#040407"
    
    TextField {
      id: appSearch
      anchors {
        top: parent.top
        left: parent.left
        right: parent.right
        margins: 18
      }
      
      placeholderText: "Search Apps..."
      placeholderTextColor: "#C3E2EC"
      color: "#C3E2EC"
      font.family: "Iosevka Nerd Font"
      font.pixelSize: 14

      background: Rectangle {
        radius: 8
        color: "#161721"
      }
      padding: 10

      // Simple Keybinds for app launcher
      onTextChanged: appListView.currentIndex = 0
      Keys.onDownPressed: appListView.incrementCurrentIndex()
      Keys.onUpPressed: appListView.decrementCurrentIndex()
      Keys.onEscapePressed: appLauncher.closeRequested()
      onAccepted: if (appLauncher.appList.length > 0) appLauncher.launchApp(appLauncher.appList[appListView.currentIndex])
    }

    ListView {
      id: appListView
      anchors {
        top: appSearch.bottom
        left: parent.left
        right: parent.right
        bottom: parent.bottom
        margins: 12
      }
      clip: true
      model: appLauncher.appList

      delegate: Rectangle {
        required property var modelData
        required property int index
        width: ListView.view.width
        height: 44
        radius: 10
        color: ListView.isCurrentItem ? "#161721" : "transparent"

        Row {
          anchors{
            left: parent.left
            leftMargin: 10
            verticalCenter: parent.verticalCenter
          }
          spacing: 12

          IconImage {
            implicitSize: 28
            
            source: {
              const icon = modelData.icon
                ? Quickshell.iconPath(modelData.icon, true)
                : ""

              return icon !== ""
                ? icon
                : Qt.resolvedUrl("../assets/icons/fallbackAppIcon.svg")
              }       
            }

          Text {
            anchors.verticalCenter: parent.verticalCenter
            text: modelData.name
            color: "#ffffff"
            font.family: "Iosevka Nerd Font"
            font.pixelSize: 14
          }
        }

        MouseArea {
          anchors.fill: parent
          hoverEnabled: true
          onEntered: appListView.currentIndex = index
          onClicked: appLauncher.launchApp(modelData)
        }
      }
    }
  }
}
