public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityResponseDataRelationshipsSchemaData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.EntityResponseDataRelationshipsSchemaData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .schema
        }

        private init(id: String, type: Datadog.EntityResponseDataRelationshipsSchemaData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.EntityResponseDataRelationshipsSchemaData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EntityResponseDataRelationshipsSchemaData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schema
    }
}
