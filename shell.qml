import Quickshell
import QtQuick
import QtQuick.Layouts

import Quickshell.Services.UPower
import Quickshell.Hyprland

PanelWindow {
  id: barBase
  
  anchors.top: true
  margins.top: 8

  width: barContent.implicitWidth
  height: barContent.implicitHeight

  color: "transparent"

  Rectangle {
    id: barContent
  
    implicitWidth: barLayout.implicitWidth + 30
    implicitHeight: barLayout.implicitHeight + 16

    anchors.fill: parent
    
    color: "#040407"
    radius: 20

    RowLayout {
      id: barLayout
      anchors.centerIn: parent
      spacing: 15 // spacing between bar content

      // content: (workspaces, time, internet, power)
      RowLayout {
        id: barWorkspaceRow
        spacing: 4 // spacing between indicators

        Repeater {
          model: 5 // number of workspace indicators

          delegate: Rectangle {
            id: workspaceIndicator

            required property int index
            readonly property int workspaceId: index + 1
            readonly property bool active:
              Hyprland.focusedWorkspace?.id === workspaceId
            
            implicitHeight: 18 // max height of workspace indicator (stops bar height jitter)
            implicitWidth: 6 // max width of workspace indicator
            color: "transparent"

            Rectangle {
              // id: workspaceIndicatorShape
              anchors.centerIn: parent
              width: parent.width
              height: workspaceIndicator.active ? 18 : 10 // switchs size for selected indicator
              radius: 2
              color: workspaceIndicator.active ? "#89b4fa" : "#585b70" // switchs color for selected indicator
              
              // Indicator Switch Animation
              Behavior on height {
                NumberAnimation { duration: 180 }
              }
              Behavior on color {
                ColorAnimation { duration: 180 }
              }
            }

            // Workspace switch click event
            MouseArea {
              anchors.fill: parent
              onClicked: {
                if (Hyprland.usingLua)
                  Hyprland.dispatch("hl.dsp.focus({ workspace = '" + parent.workspaceId + "' })")
                else
                  Hyprland.dispatch("workspace " + parent.workspaceId)
              }
            }
          }
        }
      }

      // Simple Clock
      Text { 
        text: Qt.formatDateTime(clock.date, "hh:mm a")
        color: "#C3E2EC"
      }

      // Battery Display but only if device has a battery
      Text {
        property real bat: UPower.displayDevice.percentage
        
        text: Math.round(bat * 100) + "%"
        visible: isFinite(bat) && bat > 0
        color: "#C3E2EC"
      } 
    }
  }
  
  SystemClock {
    id: clock
    precision: SystemClock.Minutes
  }
}
