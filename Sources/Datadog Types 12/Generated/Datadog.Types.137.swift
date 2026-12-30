public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeakedKey: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LeakedKeyAttributes
        public var id: String
        public let type: Datadog.LeakedKey.TypeValue

        public init(attributes: Datadog.LeakedKeyAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .leakedKeys
        }

        private init(attributes: Datadog.LeakedKeyAttributes, id: String, type: Datadog.LeakedKey.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LeakedKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LeakedKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case leakedKeys = "leaked_keys"
    }
}
