public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamOnCallRespondersDataRelationships: Hashable, Sendable, JSON.Coded {
        public var escalations: Datadog.TeamOnCallRespondersDataRelationshipsEscalations?
        public var responders: Datadog.TeamOnCallRespondersDataRelationshipsResponders?

        public init(escalations: Datadog.TeamOnCallRespondersDataRelationshipsEscalations? = nil, responders: Datadog.TeamOnCallRespondersDataRelationshipsResponders? = nil) {
            self.escalations = escalations
            self.responders = responders
        }
    }
}
