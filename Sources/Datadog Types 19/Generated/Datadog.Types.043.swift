public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityIaCCustomRuleRevisionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityIaCCustomRuleRevisionData]
        public var meta: Datadog.SecurityIaCCustomRuleRevisionsResponseMeta

        public init(data: [Datadog.SecurityIaCCustomRuleRevisionData], meta: Datadog.SecurityIaCCustomRuleRevisionsResponseMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
