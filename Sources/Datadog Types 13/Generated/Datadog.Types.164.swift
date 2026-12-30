public import Datadog_Types_1
public import Datadog_Types_6
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationRuleAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64
        public var createdBy: Datadog.RuleUser
        public var enabled: Bool
        public var modifiedAt: Int64
        public var modifiedBy: Datadog.RuleUser
        public var name: String
        public var selectors: Datadog.Selectors
        public var targets: [String]
        public var version: Int64
        public var timeAggregation: Int64?

        public init(
            createdAt: Int64,
            createdBy: Datadog.RuleUser,
            enabled: Bool,
            modifiedAt: Int64,
            modifiedBy: Datadog.RuleUser,
            name: String,
            selectors: Datadog.Selectors,
            targets: [String],
            version: Int64,
            timeAggregation: Int64? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.enabled = enabled
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.name = name
            self.selectors = selectors
            self.targets = targets
            self.version = version
            self.timeAggregation = timeAggregation
        }
    }
}
