public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRuleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TagIndexingRuleData?

        public init(data: Datadog.TagIndexingRuleData? = nil) {
            self.data = data
        }
    }
}
