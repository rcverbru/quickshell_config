import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Widgets
import Quickshell.Networking
import qs.theme as Theme
import services.Networking

Item {
  id: root

  implicitHeight: 28
  implicitWidth: bg.implicitWidth

  property color bgColor: Theme.Theme.bttnbg
  property color textColor: Theme.Theme.battText

  property bool connectionFound: false
  property string connectionType: "Unknown"

  Rectangle {
    id: networkSettings
    radius: 15
    color: Theme.Theme.widget

    property bool hovered: false

    implicitWidth: 70
    implicitHeight: implicitWidth
    Layout.fillWidth: true
    Layout.alignment: Qt.AlignHCenter
    Layout.preferredHeight: width / 2
    
    scale: systemp.hovered ? 1.05 : 1.0
    Behavior on scale {
      NumberAnimation { duration: 90; easing.type: Easing.OutQuad }
    }

    Row {
      anchors.centerIn: parent
      spacing: 6

      Text {
        // No wifi: F092F
        // strength off: F092E
        // strength 1: F091F
        // strength 2: F0922
        // strength 3: F0925
        // strength 4: F0928 
        text: String.fromCodePoint(0xF05A9)
        font.family: root.fontFamily
        font.pixelSize: root.fontSize
        color: Theme.Theme.text
        anchors.verticalCenter: parent.verticalCenter
      }

      Text { 
        text: root.cpuTemp + "°"
        font {
          family: "SF Mono"
          pixelSize: root.fontSize
          weight: 600
        }
        color: { 
          if (root.cpuTemp >= 80) return Theme.Theme.bad;
          if (root.cpuTemp >= 66) return Theme.Theme.mid;
          return Theme.Theme.good;
        } 
      }
    }

    MouseArea {
      anchors.fill: parent
      anchors.rightMargin: -root.barPadding
      anchors.bottomMargin: -root.barPadding
      hoverEnabled: true
      cursorShape: Qt.PointingHandCursor
      onEntered: { systemp.hovered = true; hoveredItem = "temp" }
      onExited: systemp.hovered = false
    }
  }

}
