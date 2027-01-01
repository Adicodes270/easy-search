import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons

// A button on the top bar of the Files (Folio) window that has the keyboard.
// Folio has no way to add one itself, so this draws it over the window.
Item {
  id: root

  property string glyph
  property string label
  // 0 is the upper of the two places beside the path, 1 the lower.
  property int slot: 0
  // The focused Files window or file dialog, or null.
  property var files: null
  readonly property alias panel: panel
  signal clicked

  function read() { if (!reader.running) reader.running = true }

  Process {
    id: reader
    command: ["hyprctl", "activewindow", "-j"]
    stdout: StdioCollector {
      onStreamFinished: {
        var w = null
        try { w = JSON.parse(text) } catch (e) {}
        root.files = w && /^folio(-chooser)?$/.test(w.class) ? w : null
      }
    }
  }
  Connections {
    target: Hyprland
    function onRawEvent(event) {
      if (/^(activewindowv2|closewindow|movewindowv2|changefloatingmode|fullscreen|workspacev2|windowtitlev2)$/.test(event.name))
        root.read()
    }
  }
  // Hyprland has no event for a window moving or changing size.
  Timer { interval: 400; repeat: true; running: root.files !== null; onTriggered: root.read() }
  Component.onCompleted: read()

  PanelWindow {
    id: panel

    readonly property var at: root.files ? root.files.at : [0, 0]
    readonly property real scale: Style.fontScale

    visible: root.files !== null
    screen: Quickshell.screens.find(s => at[0] >= s.x && at[0] < s.x + s.width && at[1] >= s.y && at[1] < s.y + s.height) ?? Quickshell.screens[0]
    color: "transparent"
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.namespace: "folio-button"
    // Above windows, below notifications.
    WlrLayershell.layer: WlrLayer.Top
    // Files keeps the keyboard, which the click's key presses go to.
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
    anchors { top: true; left: true }
    // Folio keeps 26 pixels free left of its path and search field, at any
    // text size. Its bar is 60 high, and grows with the text.
    margins.left: at[0] - screen.x + 2
    margins.top: at[1] - screen.y + Math.round((root.slot ? 31 : 7) * scale)
    implicitWidth: mouse.containsMouse ? row.implicitWidth + 12 : 23
    implicitHeight: Math.round(22 * scale)

    Rectangle {
      anchors.fill: parent
      radius: Style.cornerRadius
      color: mouse.containsMouse ? Qt.tint(Commons.Color.background, Qt.alpha(Commons.Color.accent, 0.25)) : "transparent"
      border.width: mouse.containsMouse ? 1 : 0
      border.color: Commons.Color.accent

      Row {
        id: row
        anchors.verticalCenter: parent.verticalCenter
        x: 4
        spacing: Math.round(7 * panel.scale)
        Repeater {
          // The name shows while the pointer is on the button.
          model: mouse.containsMouse ? [root.glyph, root.label] : [root.glyph]
          Text {
            required property string modelData
            text: modelData
            color: Commons.Color.foreground
            font.family: Style.font.family
            font.pixelSize: Style.font.baseSize * (modelData === root.glyph ? 1.25 : 1)
            anchors.verticalCenter: parent.verticalCenter
          }
        }
      }
      MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        Accessible.role: Accessible.Button
        Accessible.name: root.label
        onClicked: root.clicked()
      }
    }
  }
}
