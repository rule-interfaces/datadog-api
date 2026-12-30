public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSplitArrayProcessorArrayConfig: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var include: String

        public init(field: String, include: String) {
            self.field = field
            self.include = include
        }
    }
}
