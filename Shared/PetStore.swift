import Foundation

struct PetState: Codable {
    var name: String = "Моти"
    var species: String = "cat" // cat | dog | capybara
    var hunger: Int = 70
    var cozy: Int = 80
    var sleeping: Bool = false
}

enum PetStore {
    static let suiteName = "group.com.egor47.glasspet"
    static let key = "glasspet_state_v1"

    static func load() -> PetState {
        let defaults = UserDefaults(suiteName: suiteName)
        guard let data = defaults?.data(forKey: key),
              let state = try? JSONDecoder().decode(PetState.self, from: data) else {
            return PetState()
        }
        return state
    }

    static func save(_ state: PetState) {
        let defaults = UserDefaults(suiteName: suiteName)
        if let data = try? JSONEncoder().encode(state) {
            defaults?.set(data, forKey: key)
        }
    }
}
