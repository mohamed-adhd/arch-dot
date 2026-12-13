pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io
import qs.modules.common
import qs.services

Singleton {
    id: root
    property int total: 2388
    property int today: 1
    readonly property string currentDate: Qt.formatDate(DateTime.clock.date, "yyyy-MM-dd")

    function readStats() {
        try {
            const stats = JSON.parse(statsFile.text());
            root.total = Number(stats.total) || 0;
            root.today = stats.date === root.currentDate ? (Number(stats.today) || 0) : 0;
        } catch (error) {
            root.total = 2388;
            root.today = 1;
        }
    }

    FileView {
        id: statsFile
        path: Qt.resolvedUrl(`${Directories.state}/arch-dot/git-push-count.json`)
        watchChanges: true
        onLoaded: root.readStats()
        onFileChanged: reload()
    }
}
