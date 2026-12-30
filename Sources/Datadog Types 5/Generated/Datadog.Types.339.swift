public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSensitiveDataScannerProcessorActionHash: Hashable, Sendable, JSON.Coded {
        public let action: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionHash.Action
        public var options: JSON?

        public init(options: JSON? = nil) {
            self.options = options
            self.action = .hash
        }

        private init(action: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionHash.Action, options: JSON?) {
            self.action = action
            self.options = options
        }
    }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionHash.Action {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionHash {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hash
    }
}
