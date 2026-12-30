public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationOnCallEscalationQueriesItems: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var id: String?
        public var query: String?
        public var target: Datadog.IntegrationOnCallEscalationQueriesItemsTarget?

        public init(enabled: Bool? = nil, id: String? = nil, query: String? = nil, target: Datadog.IntegrationOnCallEscalationQueriesItemsTarget? = nil) {
            self.enabled = enabled
            self.id = id
            self.query = query
            self.target = target
        }
    }
}
