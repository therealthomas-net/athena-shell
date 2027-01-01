import Quickshell
import QtQuick
import QtQuick.Controls
import Qt.labs.folderlistmodel

Item {
  id: wallpaperPicker

  property url wallpaperFolder: Quickshell.env("HOME") + "/pictures/wallpapers"
  property int selectedIndex: 0
  property bool pickerOpen: false

  readonly property var imageExtensions: ["png", "jpg", "jpeg"]
  readonly property var videoExtensions: ["mp4", "mkv", "gif"]

  function isSupported(suffix) {
    const ext = suffix.toLowerCase()
    return imageExtensions.includes(ext) || videoExtensions.includes(ext)
  }

  function isVideo(suffix) {
    return videoExtensions.includes(suffix.toLowerCase())
  }

  function applyWallpaper(index) {
    if (index < 0 || index >= wallpaperFiles.count)
      return
    
    const path = wallpaperFiles.get(index, "filePath")
    const suffix = wallpaperFiles.get(index, "fileSuffix").toLowerCase()

    applyProcess.command = isVideo(suffix)
      ? ["mpvpaper", "-o", "loop", "ALL", path]
      : ["awww", "img", path, "--transition-type", "wipe"]

    applyProcess.running = true
  }

  FolderListModel {
    id: wallpaperFiles
    folder: wallpaperPicker.wallpaperFolder
    nameFilters: [
      "*.png", "*.PNG", "*.jpg", "*.JPG", "*.jpeg", "*.JPEG", "*.mp4", "*.MP4", "*.mkv", "*.MKV", "*.gif", "*.GIF"
    ]
    showDirs: false
    showDotAndDotDot: false
    sortField: FolderListModel.Name
  }

  Process {
    id: applyProcess
    command: []
    onExited: wallpaperPicker.pickerOpen = false
  }


}
