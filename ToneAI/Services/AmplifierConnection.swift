import Foundation

enum AmplifierConnectionState: Equatable {
    case disconnected
    case connected(name: String)
}

/// USB communication will be implemented only after the Mighty 8BT MKII
/// protocol and preset format have been verified.
protocol AmplifierConnecting {
    var state: AmplifierConnectionState { get }
    func connect() async throws
    func apply(_ preset: GuitarPreset) async throws
}
