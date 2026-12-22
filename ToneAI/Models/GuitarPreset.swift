import Foundation

struct GuitarPreset: Identifiable, Codable, Equatable {
    var id = UUID()
    var name: String
    var description: String
    var amplifier: String
    var gain: Double
    var bass: Double
    var middle: Double
    var treble: Double
    var presence: Double
    var effects: [PresetEffect]

    static let example = GuitarPreset(
        name: "Modern Rock",
        description: "A balanced starting point for modern rock.",
        amplifier: "Not selected",
        gain: 62,
        bass: 55,
        middle: 58,
        treble: 60,
        presence: 50,
        effects: [
            PresetEffect(name: "Reverb", amount: 18),
            PresetEffect(name: "Delay", amount: 0)
        ]
    )
}

struct PresetEffect: Identifiable, Codable, Equatable {
    var id = UUID()
    var name: String
    var amount: Double
}
