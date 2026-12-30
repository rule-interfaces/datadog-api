public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationRelationships: Hashable, Sendable, JSON.Coded {
        public var responders: Datadog.EscalationRelationshipsResponders?

        public init(responders: Datadog.EscalationRelationshipsResponders? = nil) {
            self.responders = responders
        }
    }
}
