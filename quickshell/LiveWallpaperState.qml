pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root

    property bool visible: false
    property string wallpaperDir: "/mnt/hd_ntfs/Wallpapers/"
    property var wallpapers: []
    property int selectedIndex: 0
    property string currentWallpaper: ""
    property string thumbDir: "/home/fanty/.cache/live_wallpaper_thumbs"

    function thumbFor(path) {
        if (!path) return ""
        var parts = String(path).split('/')
        var base = parts[parts.length-1]
        var name = base.replace(/\.[^/.]+$/, '')
        return thumbDir + '/' + name + '.png'
    }

    function show() { scanProcess.running = false; scanProcess.running = true; root.visible = true }
    function hide() { root.visible = false }
    function toggle() { if (root.visible) hide(); else show() }

    Process {
        id: scanProcess
        command: ["bash", "-c", "/home/fanty/.config/quickshell/scripts/generate_live_thumbs.sh '" + root.wallpaperDir + "'"]
        stdout: StdioCollector {
            onStreamFinished: {
                const list = text.trim().length > 0 ? text.trim().split("\n") : []
                console.warn("LiveWallpaper: " + list.length + " arquivos encontrados")
                root.wallpapers = list
                const idx = list.indexOf(root.currentWallpaper)
                root.selectedIndex = idx >= 0 ? idx : 0
            }
        }
    }
    Process {
        id: applyProcess
        stderr: StdioCollector {
            onStreamFinished: {
                if (text.trim() !== "")
                    console.warn("LiveWallpaper apply: " + text)
            }
        }
    }

    function applyWallpaper(path) {
        if (!path) return
        root.currentWallpaper = path
        applyProcess.command = ["bash", "/home/fanty/.config/quickshell/scripts/apply_wallpaper.sh", path]
        applyProcess.running = false
        applyProcess.running = true
    }

    function selectAndApply() {
        if (wallpapers.length === 0) return
        applyWallpaper(wallpapers[selectedIndex])
        hide()
    }

    IpcHandler {
        target: "live-wallpaper-switcher"
        function toggle() { root.toggle() }
        function show() { root.show() }
        function hide() { root.hide() }
    }
}
