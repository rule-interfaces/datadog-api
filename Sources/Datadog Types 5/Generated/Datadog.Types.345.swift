public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSensitiveDataScannerProcessorActionRedactOptions: Hashable, Sendable, JSON.Coded {
        public var replace: String

        public init(replace: String) {
            self.replace = replace
        }
    }
}
