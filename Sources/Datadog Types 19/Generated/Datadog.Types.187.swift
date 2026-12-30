public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleBasedViewAttributes: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var rules: [Datadog.RuleBasedViewRule]

        public init(count: Int64, rules: [Datadog.RuleBasedViewRule]) {
            self.count = count
            self.rules = rules
        }
    }
}
