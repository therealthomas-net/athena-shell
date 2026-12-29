import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Widgets
import QtQuick
import QtQuick.Controls

PanelWindow {
  id: appLauncher
  visible: false
  implicitWidth: 500
  implicitHeight: 420
  anchors.top: true
  margins.top: 8
  color: "transparent"
  exclusionMode: ExclusionMode.Ignore

  property var appList: DesktopEntries.applications.values.filter(app => app.name.toLowerCase().includes(appSearch.text.toLowerCase())).sort((a, b) => a.name.localeCompare(b.name))

  WlrLayershell.layer: WlrLayer.Overlay
  WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

  function launchApp(app) {
    app.execute()
    appLauncher.visible = false
  }

  onVisibleChanged: {
    if (visible) {
      appSearch.text = ""
      appListView.currentIndex = 0
      appSearch.forceActiveFocus()
    }
  }

  IpcHandler {
    target: "appLauncher"
    function toggleWindow(): void { appLauncher.visible = !appLauncher.visible }
  }

  Rectangle {
    anchors.fill: parent
    radius: 20
    color: "#040407" // background color
    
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
      font.pixelSize: 12
      background: Rectangle {
        radius: 8
        color: "#161721"
      }
      padding: 10

      // Simple Keybinds for app launcher
      onTextChanged: appListView.currentIndex = 0
      Keys.onDownPressed: appListView.incrementCurrentIndex()
      Keys.onUpPressed: appListView.decrementCurrentIndex()
      Keys.onEscapePressed: appLauncher.visible = false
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
            source: Quickshell.iconPath(modelData.icon, "application-x-executable")
          }

          Text {
            anchors.verticalCenter: parent.verticalCenter
            text: modelData.name
            color: "#C3E2EC"
            font.pixelSize: 15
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
