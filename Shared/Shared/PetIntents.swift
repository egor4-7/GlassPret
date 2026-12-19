import AppIntents
import WidgetKit

struct FeedPetIntent: AppIntent {
    static var title: LocalizedStringResource = "Покормить питомца"

    func perform() async throws -> some IntentResult {
        var s = PetStore.load()
        s.sleeping = false
        s.hunger = min(100, s.hunger + 20)
        PetStore.save(s)
        WidgetCenter.shared.reloadTimelines(ofKind: "GlassPetWidget")
        return .result()
    }
}

struct CozyPetIntent: AppIntent {
    static var title: LocalizedStringResource = "Погладить питомца"

    func perform() async throws -> some IntentResult {
        var s = PetStore.load()
        s.sleeping = false
        s.cozy = min(100, s.cozy + 15)
        PetStore.save(s)
        WidgetCenter.shared.reloadTimelines(ofKind: "GlassPetWidget")
        return .result()
    }
}
