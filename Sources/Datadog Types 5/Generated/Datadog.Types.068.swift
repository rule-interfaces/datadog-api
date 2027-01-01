public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricFilteringEntryAttributes: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var attachedPolicies: [String]?
        public var updatedTimestamp: Int64?

        public init(value: String, attachedPolicies: [String]? = nil, updatedTimestamp: Int64? = nil) {
            self.value = value
            self.attachedPolicies = attachedPolicies
            self.updatedTimestamp = updatedTimestamp
        }
    }
}
