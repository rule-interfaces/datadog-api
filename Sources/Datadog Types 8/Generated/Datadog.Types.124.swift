public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageAttributionTypesAttributes: Hashable, Sendable, JSON.Coded {
        public var values: [String]?

        public init(values: [String]? = nil) {
            self.values = values
        }
    }
}
