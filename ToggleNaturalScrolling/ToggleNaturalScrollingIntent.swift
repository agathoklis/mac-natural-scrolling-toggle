//
//  ToggleNaturalScrollingIntent.swift
//  Add to BOTH targets: ToggleNaturalScrolling (app) and Widget (extension).
//

import AppIntents
import WidgetKit

/// Darwin notification name the widget uses to ask the running app to toggle.
let toggleRequestNotification = "io.github.agathoklis.ToggleNaturalScrolling.toggleRequested"

struct ToggleNaturalScrollingIntent: AppIntent {
    static var title: LocalizedStringResource = "Toggle Natural Scrolling"

    func perform() async throws -> some IntentResult {
        // Runs in the sandboxed widget extension: it can't change the system
        // setting itself, so it signals the (non-sandboxed, always-running) app.
        CFNotificationCenterPostNotification(
            CFNotificationCenterGetDarwinNotifyCenter(),
            CFNotificationName(toggleRequestNotification as CFString),
            nil, nil, true)
        return .result()
    }
}

struct ToggleNaturalScrollingShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: ToggleNaturalScrollingIntent(),
            phrases: ["Toggle natural scrolling with \(.applicationName)"],
            shortTitle: "Toggle Natural Scrolling",
            systemImageName: "arrow.up.and.down"
        )
    }
}
