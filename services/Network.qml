pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Networking

Singleton {
  id: root

  readonly property var wifiDevice: Networking.devices.values.find(d => d.type === DeviceType.Wifi) ?? null
  readonly property var wiredDevice: Networking.devices.values.find(d => d.type === DeviceType.ethernet) ?? null
  property real downBps: 0
  property real upBps: 0

  Timer {
    id: speedSamplingTimer
    interval: 1000
    running: true
    repeat: true
    triggeredOnStart: true

    onTriggered: {
      networkSpeedStatus.running = True
    }
  }

  Process {
    id: networkSpeedStatus
    running: true

    Component.onCompleted: console.log(root.wifiDevice, root.wiredDevice)
    command: [
    ]
  }
}
