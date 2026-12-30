public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineWebsocketSourceTlsEnabled: Hashable, Sendable, JSON.Coded {
        public let mode: Datadog.ObservabilityPipelineWebsocketSourceTlsEnabled.Mode

        public init() {
            self.mode = .enabled
        }

        private init(mode: Datadog.ObservabilityPipelineWebsocketSourceTlsEnabled.Mode) {
            self.mode = mode
        }
    }
}

extension Datadog.ObservabilityPipelineWebsocketSourceTlsEnabled.Mode {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineWebsocketSourceTlsEnabled {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}
