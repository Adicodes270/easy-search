import QtQuick
import Quickshell
import Quickshell.Io

// Folio reads plugins from its own folder, not Omarchy's, so this puts the
// Folio plugin there while easy-search is enabled. It draws nothing.
Item {
  id: root

  property var shell: null
  readonly property string tool: decodeURIComponent(Qt.resolvedUrl("folio-plugin").toString().replace(/^file:\/\//, ""))

  Process {
    id: installer
    command: [root.tool, "install"]
    stderr: StdioCollector {
      onStreamFinished: if (text.trim() !== "") console.warn("easy-search:", text.trim())
    }
  }

  Component.onCompleted: installer.running = true
  // Also runs when the shell reloads; the script removes only when disabled.
  Component.onDestruction: Quickshell.execDetached([root.tool, "remove"])
}
