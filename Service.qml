import QtQuick
import Quickshell

FolioButton {
  property var shell: null

  glyph: "\u{F0349}"
  label: "Search"
  onClicked: Quickshell.execDetached([decodeURIComponent(Qt.resolvedUrl("search").toString().replace(/^file:\/\//, "")), panel.scale])
}
