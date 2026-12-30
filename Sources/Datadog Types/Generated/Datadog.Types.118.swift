public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRuleVersionHistoryData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RuleVersionHistory?
        public var id: String?
        public var type: String?

        public init(attributes: Datadog.RuleVersionHistory? = nil, id: String? = nil, type: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}
