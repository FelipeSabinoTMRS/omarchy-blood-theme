// Blood theme: live "System Clock" wallpaper overlay.
// Draws the site's halftone clock with hands set to the real local time, on top
// of backgrounds/3-blood-clock.png, only while that wallpaper is the current one.
// Runs as its own Quickshell instance: quickshell -p <this dir>
import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

ShellRoot {
  id: root

  readonly property string home: Quickshell.env("HOME")
  readonly property string bgLink: home + "/.local/state/omarchy/current/background"
  readonly property string themeNameFile: home + "/.local/state/omarchy/current/theme.name"
  property string bgPath: ""
  property string themeName: ""
  readonly property bool active: themeName === "blood" && bgPath.split("/").pop() === "3-blood-clock.png"

  // Reference wallpaper geometry (3840x2160).
  readonly property real refW: 3840
  readonly property real refH: 2160
  readonly property real clockX: 1920
  readonly property real clockY: 1010
  readonly property real unitPx: 8.2      // wallpaper px per clock unit
  readonly property real assetK: 10       // sprite px per clock unit

  function readFile(path) {
    try {
      const x = new XMLHttpRequest()
      x.open("GET", "file://" + path, false)
      x.send()
      return (x.responseText || "").trim()
    } catch (e) { return "" }
  }

  Process {
    id: resolver
    command: ["bash", "-c", 'readlink -f "$HOME/.local/state/omarchy/current/background"; cat "$HOME/.local/state/omarchy/current/theme.name" 2>/dev/null']
    stdout: StdioCollector {
      onStreamFinished: {
        const lines = text.trim().split("\n")
        root.bgPath = lines[0] || ""
        root.themeName = (lines[1] || "").trim()
      }
    }
  }
  Timer {
    interval: 1000; running: true; repeat: true; triggeredOnStart: true
    onTriggered: if (!resolver.running) resolver.running = true
  }

  // Shared time, updated once per frame while visible.
  property real hourAngle: 0
  property real minuteAngle: 0
  property real secondAngle: 0
  function tick() {
    const d = new Date()
    const sec = d.getSeconds() + d.getMilliseconds() / 1000
    const min = d.getMinutes() + sec / 60
    const hr = (d.getHours() % 12) + min / 60
    secondAngle = sec / 60 * 360
    minuteAngle = min / 60 * 360
    hourAngle = hr / 12 * 360
  }
  Component.onCompleted: tick()

  Variants {
    model: Quickshell.screens
    PanelWindow {
      id: win
      required property var modelData
      screen: modelData
      visible: root.active
      color: "transparent"
      anchors { top: true; bottom: true; left: true; right: true }
      exclusionMode: ExclusionMode.Ignore
      mask: Region {}
      WlrLayershell.namespace: "blood-clock"
      WlrLayershell.layer: WlrLayer.Bottom
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None

      // Cover scaling, same as Omarchy's PreserveAspectCrop, centered.
      readonly property real k: Math.max(width / root.refW, height / root.refH)
      readonly property real offX: (width - root.refW * k) / 2
      readonly property real offY: (height - root.refH * k) / 2
      readonly property real cx: offX + root.clockX * k
      readonly property real cy: offY + root.clockY * k
      readonly property real spriteScale: k * root.unitPx / root.assetK

      // ~30 fps is enough for the sweeping second hand and keeps CPU low.
      Timer {
        interval: 33; repeat: true; running: win.visible
        onTriggered: root.tick()
      }

      Image {
        source: "face.png"
        x: win.offX + 1267 * win.k
        y: win.offY + 499 * win.k
        width: 1232 * win.k
        height: 1022 * win.k
        smooth: true
        mipmap: true
        asynchronous: false
      }

      component Hand: Image {
        id: hand
        property real ox: 0
        property real oy: 0
        property real angle: 0
        x: win.cx - ox * win.spriteScale
        y: win.cy - oy * win.spriteScale
        width: implicitWidth * win.spriteScale
        height: implicitHeight * win.spriteScale
        smooth: true
        mipmap: true
        transform: Rotation {
          origin.x: hand.ox * win.spriteScale
          origin.y: hand.oy * win.spriteScale
          angle: hand.angle
        }
      }
      Hand { source: "hour.png";   ox: 45; oy: 265; angle: root.hourAngle }
      Hand { source: "minute.png"; ox: 32; oy: 390; angle: root.minuteAngle }
      Hand { source: "second.png"; ox: 31; oy: 443; angle: root.secondAngle }
      Image {
        source: "pin.png"
        width: 88 * win.spriteScale
        height: 88 * win.spriteScale
        x: win.cx - 44 * win.spriteScale
        y: win.cy - 44 * win.spriteScale
        smooth: true
        mipmap: true
      }
    }
  }
}
