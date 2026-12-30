public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToIncidentImpacts: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RelationshipToIncidentImpactData]

        public init(data: [Datadog.RelationshipToIncidentImpactData]) {
            self.data = data
        }
    }
}
