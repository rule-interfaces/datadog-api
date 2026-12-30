public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringListRulesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityMonitoringRuleResponse]?
        public var meta: Datadog.ResponseMetaAttributes?

        public init(data: [Datadog.SecurityMonitoringRuleResponse]? = nil, meta: Datadog.ResponseMetaAttributes? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
