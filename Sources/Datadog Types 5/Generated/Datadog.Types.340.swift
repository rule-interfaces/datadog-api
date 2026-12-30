public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSensitiveDataScannerProcessorScopeAll: Hashable, Sendable, JSON.Coded {
        public let target: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeAll.Target

        public init() {
            self.target = .all
        }

        private init(target: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeAll.Target) {
            self.target = target
        }
    }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeAll.Target {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeAll {
    public enum Target: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case all
    }
}
