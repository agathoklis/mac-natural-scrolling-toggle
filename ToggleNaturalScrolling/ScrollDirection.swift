//
//  ScrollDirection.swift
//  Add to BOTH targets: ToggleNaturalScrolling (app) and Widget (extension).
//

import Foundation

enum ScrollDirection {
    private static let key = "com.apple.swipescrolldirection" as CFString

    /// Current "Natural scrolling" state. Defaults to `true` (macOS default) if unset.
    static var isNatural: Bool {
        CFPreferencesGetAppBooleanValue(key, kCFPreferencesAnyApplication, nil)
    }

    private static let activateSettings =
        "/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings"

    /// Write the new value and apply it live (no logout).
    /// Only works from a NON-sandboxed process (the app), not the widget extension.
    static func set(_ natural: Bool) {
        CFPreferencesSetValue(key, natural as CFBoolean,
                              kCFPreferencesAnyApplication,
                              kCFPreferencesCurrentUser, kCFPreferencesAnyHost)
        CFPreferencesSynchronize(kCFPreferencesAnyApplication,
                                 kCFPreferencesCurrentUser, kCFPreferencesAnyHost)

        // Make WindowServer re-read the setting immediately (no logout required).
        let task = Process()
        task.executableURL = URL(fileURLWithPath: activateSettings)
        task.arguments = ["-u"]
        try? task.run()
        task.waitUntilExit()
    }

    static func toggle() {
        set(!isNatural)
    }
}
