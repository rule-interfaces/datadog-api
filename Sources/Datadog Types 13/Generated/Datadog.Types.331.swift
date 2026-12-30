public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSensitiveDataScannerProcessorScopeExclude: Hashable, Sendable, JSON.Coded {
        public var options: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeOptions
        public let target: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeExclude.Target

        public init(options: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeOptions) {
            self.options = options
            self.target = .exclude
        }

        private init(options: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeOptions, target: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeExclude.Target) {
            self.options = options
            self.target = target
        }
    }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeExclude.Target {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeExclude {
    public enum Target: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exclude
    }
}
