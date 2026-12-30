public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HTTPTokenUpdate: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Datadog.HTTPTokenUpdate.TypeValue
        public var value: Datadog.HTTPTokenValue
        public var deleted: Bool?

        public init(name: String, value: Datadog.HTTPTokenValue, deleted: Bool? = nil) {
            self.name = name
            self.value = value
            self.deleted = deleted
            self.type = .secret
        }

        private init(name: String, type: Datadog.HTTPTokenUpdate.TypeValue, value: Datadog.HTTPTokenValue, deleted: Bool?) {
            self.name = name
            self.type = type
            self.value = value
            self.deleted = deleted
        }
    }
}

extension Datadog.HTTPTokenUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.HTTPTokenUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secret = "SECRET"
    }
}
