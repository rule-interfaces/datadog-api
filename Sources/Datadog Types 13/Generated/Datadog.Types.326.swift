public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSensitiveDataScannerProcessorActionRedact: Hashable, Sendable, JSON.Coded {
        public let action: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionRedact.Action
        public var options: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionRedactOptions

        public init(options: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionRedactOptions) {
            self.options = options
            self.action = .redact
        }

        private init(action: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionRedact.Action, options: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionRedactOptions) {
            self.action = action
            self.options = options
        }
    }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionRedact.Action {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionRedact {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redact
    }
}
