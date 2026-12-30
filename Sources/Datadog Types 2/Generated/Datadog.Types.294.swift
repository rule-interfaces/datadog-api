public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityResponseDataRelationshipsIncidentsDataItems: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.EntityResponseDataRelationshipsIncidentsDataItems.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .incident
        }

        private init(id: String, type: Datadog.EntityResponseDataRelationshipsIncidentsDataItems.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.EntityResponseDataRelationshipsIncidentsDataItems.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EntityResponseDataRelationshipsIncidentsDataItems {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incident
    }
}
