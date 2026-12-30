public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSensitiveDataScannerProcessorCustomPattern: Hashable, Sendable, JSON.Coded {
        public var options: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorCustomPatternOptions
        public let type: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorCustomPattern.TypeValue

        public init(options: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorCustomPatternOptions) {
            self.options = options
            self.type = .custom
        }

        private init(options: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorCustomPatternOptions, type: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorCustomPattern.TypeValue) {
            self.options = options
            self.type = type
        }
    }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessorCustomPattern.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessorCustomPattern {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
