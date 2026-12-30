import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick

import "modules"

PanelWindow {
  id: shellPanel
  anchors.top: true
  margins.top: 8

  // Resize container to fit content
  implicitWidth: shell.activeMenu === "bar"
    ? shellBar.implicitWidth
    : shell.activeMenu === "closed"
      ? 0
      : menuLoader.implicitWidth

  implicitHeight: shell.activeMenu === "bar"
    ? shellBar.implicitHeight
    : shell.activeMenu === "closed"
      ? 0
      : menuLoader.implicitHeight

  // Animate Width and Height Change
  Behavior on implicitWidth {
    NumberAnimation {
      duration: 220
      easing.type: Easing.OutCubic
    }
  }

  Behavior on implicitHeight {
    NumberAnimation {
      duration: 220
      easing.type: Easing.OutCubic
    }
  }
  
  // Remove container background
  color: "transparent"

  // Make page content change to fit bar only
  exclusionMode: ExclusionMode.Normal
  exclusiveZone: shellBar.implicitHeight + 8

  // Make sure that every other window overlays windows and
  // app launcher takes focus of keyboard when open
  WlrLayershell.layer: shell.activeMenu === "bar" || shell.activeMenu === "closed"
    ? WlrLayer.Top
    : WlrLayer.Overlay

  WlrLayershell.keyboardFocus: shell.activeMenu === "appLauncher"
    ? WlrKeyboardFocus.Exclusive
    : WlrKeyboardFocus.None

  // Sub-Container for non-default pages
  Item {
    id: shell
    anchors.fill: parent
    property string activeMenu: "bar"
    
    // Loads modules/Bar
    Bar {
      id: shellBar
      anchors.top: parent.top
      visible: shell.activeMenu === "bar"
    }

    // Helps with loading non default pages and keeping menu size consistency and helps with system resources
    Loader {
      id: menuLoader
      anchors.top: parent.top

      sourceComponent: {
        switch (shell.activeMenu) {
          case "appLauncher":
            return launcherPage // refers to the component listed below
          default:
            return null
        }
      }

      // Runs when a component of menuLoader is loaded
      onLoaded: {
        if (shell.activeMenu === "appLauncher")
          Qt.callLater(item.resetSearch) // calls after it fully loads window
      }
    }
    
    // Allows a response from a page that is open in the menuLoader
    Connections {
      target: menuLoader.item

      function onCloseRequested(): void {
        shell.activeMenu = "bar"
      }
    }
  }
  
  // Pages that the menuLoader can Open
  Component {
    id: launcherPage
    Launcher { }
  }
  
  // Action Handler allows the menu to open or close from other configs such as hyprload keybinds
  IpcHandler {
    target: "athenaShell"

    // set visiblity of all pages to false (unused at the moment)
    function closeAll(): void {
      shell.activeMenu = "closed"
    }

    // toggles between bar and appLauncher
    function toggleLauncher(): void {
      shell.activeMenu = shell.activeMenu === "appLauncher"
        ? "bar"
        : "appLauncher"
    }
  }
}

