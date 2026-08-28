//
//  Widget.swift
//  Widget
//

import WidgetKit
import SwiftUI
import AppIntents

struct ScrollEntry: TimelineEntry {
    let date: Date
    let isNatural: Bool
}

struct ScrollProvider: TimelineProvider {
    func placeholder(in context: Context) -> ScrollEntry {
        ScrollEntry(date: .now, isNatural: true)
    }

    func getSnapshot(in context: Context, completion: @escaping (ScrollEntry) -> Void) {
        completion(ScrollEntry(date: .now, isNatural: ScrollDirection.isNatural))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<ScrollEntry>) -> Void) {
        let entry = ScrollEntry(date: .now, isNatural: ScrollDirection.isNatural)
        completion(Timeline(entries: [entry], policy: .never))
    }
}

struct NaturalScrollingWidgetView: View {
    var entry: ScrollEntry

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: entry.isNatural ? "arrow.up.and.down" : "arrow.down.and.up")
                .font(.largeTitle)
            Text(entry.isNatural ? "Natural" : "Standard")
                .font(.headline)
            Button("Toggle", intent: ToggleNaturalScrollingIntent())
        }
        .containerBackground(.fill.tertiary, for: .widget)
    }
}

struct NaturalScrollingWidget: Widget {
    let kind = "NaturalScrollingWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: ScrollProvider()) { entry in
            NaturalScrollingWidgetView(entry: entry)
        }
        .configurationDisplayName("Natural Scrolling")
        .description("Toggle macOS natural scrolling.")
        .supportedFamilies([.systemSmall])
    }
}
