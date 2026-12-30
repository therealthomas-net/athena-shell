import Quickshell
import QtQuick

//PanelWindow {
//  id: barBase
//  anchors.top: true
//  margins.top: 8
//  implicitHeight: barContent.implicitHeight
//  implicitWidth: barContent.implicitWidth
//  color: "transparent"

Rectangle {
  id: barContent
  implicitHeight: barDisplay.implicitHeight + 16
  implicitWidth: barDisplay.implicitWidth + 30
  anchors.fill: parent
  color: "#040407"
  radius: 20

  Text {
    id: barDisplay
    anchors.centerIn: parent
    color: "white"

    text: Qt.formatDateTime(clock.date, "hh:mm ap • ddd MMM dd")

    SystemClock {
      id: clock
      precision: SystemClock.Seconds
    }
  }
}
//}
