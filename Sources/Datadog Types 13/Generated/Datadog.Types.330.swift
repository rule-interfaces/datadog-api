public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSensitiveDataScannerProcessorScopeInclude: Hashable, Sendable, JSON.Coded {
        public var options: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeOptions
        public let target: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeInclude.Target

        public init(options: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeOptions) {
            self.options = options
            self.target = .include
        }

        private init(options: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeOptions, target: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeInclude.Target) {
            self.options = options
            self.target = target
        }
    }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeInclude.Target {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeInclude {
    public enum Target: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case include
    }
}
