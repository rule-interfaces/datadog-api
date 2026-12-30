public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityIaCCustomRulesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityIaCCustomRuleData]
        public var meta: Datadog.SecurityIaCCustomRulesResponseMeta

        public init(data: [Datadog.SecurityIaCCustomRuleData], meta: Datadog.SecurityIaCCustomRulesResponseMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
