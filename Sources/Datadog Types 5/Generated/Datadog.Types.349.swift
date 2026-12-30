public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSensitiveDataScannerProcessorScopeOptions: Hashable, Sendable, JSON.Coded {
        public var fields: [String]

        public init(fields: [String]) {
            self.fields = fields
        }
    }
}
