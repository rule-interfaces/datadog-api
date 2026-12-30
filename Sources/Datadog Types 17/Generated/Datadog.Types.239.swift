public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationOnCall: Hashable, Sendable, JSON.Coded {
        public var autoAssignOnCall: Bool?
        public var enabled: Bool?
        public var escalationQueries: [Datadog.IntegrationOnCallEscalationQueriesItems]?

        public init(autoAssignOnCall: Bool? = nil, enabled: Bool? = nil, escalationQueries: [Datadog.IntegrationOnCallEscalationQueriesItems]? = nil) {
            self.autoAssignOnCall = autoAssignOnCall
            self.enabled = enabled
            self.escalationQueries = escalationQueries
        }
    }
}
