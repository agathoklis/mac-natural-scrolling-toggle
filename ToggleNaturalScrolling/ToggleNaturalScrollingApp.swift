//
//  ToggleNaturalScrollingApp.swift
//  ToggleNaturalScrolling
//

import SwiftUI
import WidgetKit
import ServiceManagement

@main
struct ToggleNaturalScrollingApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

final class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationDidFinishLaunching(_ notification: Notification) {
        // Keep the app running after login so the widget can reach it.
        try? SMAppService.mainApp.register()

        let center = CFNotificationCenterGetDarwinNotifyCenter()

        // Widget button -> toggle the setting.
        CFNotificationCenterAddObserver(
            center, nil,
            { _, _, _, _, _ in
                ScrollDirection.toggle()
                WidgetCenter.shared.reloadAllTimelines()
            },
            toggleRequestNotification as CFString,
            nil, .deliverImmediately)

        // Setting changed elsewhere (System Settings, etc.) -> refresh the widget.
        DistributedNotificationCenter.default().addObserver(
            forName: Notification.Name("SwipeScrollDirectionDidChangeNotification"),
            object: nil, queue: .main
        ) { _ in
            WidgetCenter.shared.reloadAllTimelines()
        }
    }
}
