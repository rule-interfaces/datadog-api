public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityResponseDataRelationshipsRawSchemaData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.EntityResponseDataRelationshipsRawSchemaData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .rawSchema
        }

        private init(id: String, type: Datadog.EntityResponseDataRelationshipsRawSchemaData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.EntityResponseDataRelationshipsRawSchemaData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EntityResponseDataRelationshipsRawSchemaData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rawSchema
    }
}
