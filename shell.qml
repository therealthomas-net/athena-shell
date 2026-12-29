import Quickshell
import QtQuick
import QtQuick.Layouts

import Quickshell.Services.UPower
import Quickshell.Hyprland
import Quickshell.Networking

import "modules"

PanelWindow {
  id: barBase
  anchors.top: true
  margins.top: 8
  implicitWidth: barContent.implicitWidth
  implicitHeight: barContent.implicitHeight
  color: "transparent"

  Launcher { }

  Rectangle {
    id: barContent
    implicitWidth: barLayout.implicitWidth + 30
    implicitHeight: barLayout.implicitHeight + 16
    anchors.fill: parent
    color: "#040407" // background color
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
              color: workspaceIndicator.active ? "#45C3EB" : "#365B7D" // switchs color for selected indicator
              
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
        color: "#C3E2EC" // Text Color
      }

      // Network Status
      Text {
        font.family: "JetBrainsMono Nerd Font"
        color: "#45C3EB" // Active Icon Color
        
        property var currentNetDevice: {
          // Gets active network device if connected otherwise return null
          for (const netDevice of Networking.devices.values) {
            if (netDevice.connected)
              return netDevice
          }
          return null
        }

        text: {
          if (!currentNetDevice) {
            return "󰤮 " // Disconnected icon
          } else if (currentNetDevice.type === DeviceType.Wired) {
            return "󰈀 " // Wired Connection icon
          } else if (currentNetDevice.type === DeviceType.Wifi) {
            const currentNet = currentNetDevice.networks.values.find(n => n.connected)
            const currentNetStrength = currentNet?.signalStrength ?? 0

            if (currentNetStrength < 0.25) {
              return "󰤟 " // Low Connection icon
            } else if (currentNetStrength < 0.5) {
              return "󰤢 " // Low Mid Connection Icon
            } else if (currentNetStrength < 0.75) {
              return "󰤥 " // High Mid Connection Icon
            } else {
              return "󰤨 " // Full Connection Icon
            }
          } else {
            return "󰤫 " // Fallback Connection  
          }
        }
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
