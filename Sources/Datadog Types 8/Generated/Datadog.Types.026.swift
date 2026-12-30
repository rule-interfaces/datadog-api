public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRuleExemptionCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var reason: String

        public init(reason: String) {
            self.reason = reason
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRuleExemptionUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var reason: String

        public init(reason: String) {
            self.reason = reason
        }
    }
}
