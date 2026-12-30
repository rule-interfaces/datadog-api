public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.IncidentResponseData.TypeValue
        public var attributes: Datadog.IncidentResponseAttributes?
        public var relationships: Datadog.IncidentResponseRelationships?

        @inline(never)
        public init(id: String, attributes: Datadog.IncidentResponseAttributes? = nil, relationships: Datadog.IncidentResponseRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .incidents
        }

        private init(id: String, type: Datadog.IncidentResponseData.TypeValue, attributes: Datadog.IncidentResponseAttributes?, relationships: Datadog.IncidentResponseRelationships?) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidents
    }
}
