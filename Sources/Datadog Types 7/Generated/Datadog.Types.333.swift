public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPageAsIncludedRelationshipsCreatedByUserData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.StatusPageAsIncludedRelationshipsCreatedByUserData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .users
        }

        private init(id: String, type: Datadog.StatusPageAsIncludedRelationshipsCreatedByUserData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.StatusPageAsIncludedRelationshipsCreatedByUserData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.StatusPageAsIncludedRelationshipsCreatedByUserData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case users
    }
}
