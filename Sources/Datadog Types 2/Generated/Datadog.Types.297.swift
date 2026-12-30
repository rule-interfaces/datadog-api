public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityResponseDataRelationshipsRelatedEntitiesDataItems: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.EntityResponseDataRelationshipsRelatedEntitiesDataItems.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .relatedEntity
        }

        private init(id: String, type: Datadog.EntityResponseDataRelationshipsRelatedEntitiesDataItems.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.EntityResponseDataRelationshipsRelatedEntitiesDataItems.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EntityResponseDataRelationshipsRelatedEntitiesDataItems {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case relatedEntity
    }
}
