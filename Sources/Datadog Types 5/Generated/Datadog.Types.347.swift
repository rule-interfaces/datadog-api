public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSensitiveDataScannerProcessorCustomPatternOptions: Hashable, Sendable, JSON.Coded {
        public var rule: String
        public var description: String?

        public init(rule: String, description: String? = nil) {
            self.rule = rule
            self.description = description
        }
    }
}
