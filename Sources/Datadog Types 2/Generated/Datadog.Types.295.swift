public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityResponseDataRelationshipsOncallsDataItems: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.EntityResponseDataRelationshipsOncallsDataItems.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .oncall
        }

        private init(id: String, type: Datadog.EntityResponseDataRelationshipsOncallsDataItems.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.EntityResponseDataRelationshipsOncallsDataItems.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EntityResponseDataRelationshipsOncallsDataItems {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oncall
    }
}
