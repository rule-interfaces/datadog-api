public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToIncidentUserDefinedFields: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RelationshipToIncidentUserDefinedFieldData]

        public init(data: [Datadog.RelationshipToIncidentUserDefinedFieldData]) {
            self.data = data
        }
    }
}
