public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentRelationshipData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.IncidentRelationshipData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .incidents
        }

        private init(id: String, type: Datadog.IncidentRelationshipData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IncidentRelationshipData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentRelationshipData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidents
    }
}
