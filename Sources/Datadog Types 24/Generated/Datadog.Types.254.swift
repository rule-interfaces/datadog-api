public import Datadog_Types_1
public import Datadog_Types_23
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleVersions: Hashable, Sendable, JSON.Coded {
        public var changes: [Datadog.VersionHistoryUpdate]?
        public var rule: Datadog.SecurityMonitoringRuleResponse?

        public init(changes: [Datadog.VersionHistoryUpdate]? = nil, rule: Datadog.SecurityMonitoringRuleResponse? = nil) {
            self.changes = changes
            self.rule = rule
        }
    }
}
