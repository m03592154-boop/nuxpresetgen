import Foundation

protocol PresetGenerating {
    func generatePreset(from request: String, basedOn preset: GuitarPreset?) async throws -> GuitarPreset
}

enum PresetGenerationError: LocalizedError {
    case modelNotInstalled
    case invalidOutput

    var errorDescription: String? {
        switch self {
        case .modelNotInstalled:
            return "The local AI model has not been added yet."
        case .invalidOutput:
            return "The model returned preset data that could not be validated."
        }
    }
}

/// Placeholder boundary for the future on-device model.
/// The UI must not pretend to generate a real preset until inference is connected.
struct LocalPresetGenerator: PresetGenerating {
    func generatePreset(from request: String, basedOn preset: GuitarPreset?) async throws -> GuitarPreset {
        throw PresetGenerationError.modelNotInstalled
    }
}
