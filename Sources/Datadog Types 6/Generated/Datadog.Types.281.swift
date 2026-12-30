public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToLeakedKeyData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.RelationshipToLeakedKeyData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .leakedKeys
        }

        private init(id: String, type: Datadog.RelationshipToLeakedKeyData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RelationshipToLeakedKeyData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RelationshipToLeakedKeyData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case leakedKeys = "leaked_keys"
    }
}
