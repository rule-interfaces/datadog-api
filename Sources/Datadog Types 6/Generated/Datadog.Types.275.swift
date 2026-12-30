public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToIncidentData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.RelationshipToIncidentData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .incidents
        }

        private init(id: String, type: Datadog.RelationshipToIncidentData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RelationshipToIncidentData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RelationshipToIncidentData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidents
    }
}
