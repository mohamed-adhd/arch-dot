pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io
import qs.modules.common
import qs.services

Singleton {
    id: root
    property string quote: ""

    function chooseQuote() {
        const count = GitPushStats.commitsToday;
        const section = count === 0 ? "zero" : count >= 5 && count <= 15 ? "5-15" : count > 15 ? "over-15" : "";
        if (!section) {
            root.quote = "";
            return;
        }

        const lines = quotesFile.text().split(/\r?\n/);
        let currentSection = "";
        const candidates = [];
        for (const rawLine of lines) {
            const line = rawLine.trim();
            const header = line.match(/^\[([^\]]+)\]$/);
            if (header) {
                currentSection = header[1];
            } else if (currentSection === section && line.length > 0 && !line.startsWith("#")) {
                candidates.push(line);
            }
        }
        root.quote = candidates.length > 0 ? candidates[Math.floor(Math.random() * candidates.length)] : "";
    }

    FileView {
        id: quotesFile
        path: Qt.resolvedUrl(`${Directories.config}/arch-dot/commit-quotes.txt`)
        watchChanges: true
        onLoaded: root.chooseQuote()
        onFileChanged: reload()
    }

    Connections {
        target: GitPushStats
        function onCommitsTodayChanged() {
            root.chooseQuote();
        }
    }
}
