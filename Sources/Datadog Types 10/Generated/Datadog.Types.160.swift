public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTagKeyAttributes: Hashable, Sendable, JSON.Coded {
        public var sources: [String]
        public var value: String
        public var details: Datadog.CostTagKeyDetails?

        public init(sources: [String], value: String, details: Datadog.CostTagKeyDetails? = nil) {
            self.sources = sources
            self.value = value
            self.details = details
        }
    }
}
