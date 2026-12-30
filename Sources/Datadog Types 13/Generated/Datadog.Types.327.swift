public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSensitiveDataScannerProcessorActionPartialRedact: Hashable, Sendable, JSON.Coded {
        public let action: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionPartialRedact.Action
        public var options: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionPartialRedactOptions

        public init(options: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionPartialRedactOptions) {
            self.options = options
            self.action = .partialRedact
        }

        private init(
            action: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionPartialRedact.Action,
            options: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionPartialRedactOptions
        ) {
            self.action = action
            self.options = options
        }
    }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionPartialRedact.Action {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionPartialRedact {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case partialRedact = "partial_redact"
    }
}
