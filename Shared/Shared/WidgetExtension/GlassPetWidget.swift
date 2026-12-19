import SwiftUI
import WidgetKit

struct PetEntry: TimelineEntry {
    let date: Date
    let state: PetState
}

struct PetProvider: TimelineProvider {
    func placeholder(in context: Context) -> PetEntry {
        PetEntry(date: .now, state: PetState())
    }
    func getSnapshot(in context: Context, completion: @escaping (PetEntry) -> Void) {
        completion(PetEntry(date: .now, state: PetStore.load()))
    }
    func getTimeline(in context: Context, completion: @escaping (Timeline<PetEntry>) -> Void) {
        let entry = PetEntry(date: .now, state: PetStore.load())
        let next = Calendar.current.date(byAdding: .minute, value: 30, to: .now) ?? .now.addingTimeInterval(1800)
        completion(Timeline(entries: [entry], policy: .after(next)))
    }
}

struct GlassPetWidgetView: View {
    var entry: PetEntry

    private var emoji: String {
        if entry.state.sleeping { return "😴" }
        switch entry.state.species {
        case "dog": return entry.state.hunger < 30 ? "🥺" : "🐶"
        case "capybara": return entry.state.hunger < 30 ? "🍃" : "🦫"
        default: return entry.state.hunger < 30 ? "😿" : "🐱"
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(entry.state.name).font(.headline)
                Spacer()
                Text(emoji).font(.title2)
            }
            ProgressView("Сытость", value: Double(entry.state.hunger), total: 100)
            HStack(spacing: 8) {
                Button(intent: FeedPetIntent()) { Text("Корм") }
                Button(intent: CozyPetIntent()) { Text("Ласка") }
            }
            .buttonStyle(.borderedProminent)
        }
        .containerBackground(.ultraThinMaterial, for: .widget)
    }
}

@main
struct GlassPetWidget: Widget {
    let kind = "GlassPetWidget"
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: PetProvider()) { entry in
            GlassPetWidgetView(entry: entry)
        }
        .configurationDisplayName("GlassPet")
        .description("Питомец на главном экране.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}
