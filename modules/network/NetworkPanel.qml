import QtQuick
import QtQuick.Layouts
import Quickshell
import qs.theme as Theme
import qs.modules.common.widgets

Rectangle {
  id: network

  property bool hovered: false
  property bool open: false

  property list<real> downHist: []
  property list<real> upHist: []

  clip: true
  implicitWidth: open ? content.implicitWidth + 32 : 0
  Behavior on implicitWidth { NumberAnimation { duration: 250; easing.type: Easing.OutCubic } }

  implicitHeight: content.implicitHeight + 32

  topRightRadius: 20
  bottomRightRadius: 20

  color: Theme.Theme.background

  Rectangle {
    radius: 20

    implicitHeight: content.implicitHeight + 16
    implicitWidth: content.implicitWidth + 16
    color: Theme.Theme.widget
    anchors.centerIn: parent

    ColumnLayout {
      id: content
      anchors.centerIn: parent
      spacing: 8

      Graph {
        id: upgraph

        title: "Upload Bytes per Second"
        values: network.upHist
      }
      Graph {
        id: downgraph

        title: "Download Bytes per Second"
        values: network.downHist
      }
    }
  }


  MouseArea {
    anchors.fill: parent
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    onEntered: monitors.hovered = true
    onExited: monitors.hovered = false
  }
}
