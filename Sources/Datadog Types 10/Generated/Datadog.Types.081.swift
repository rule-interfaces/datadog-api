public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseIncludedUser: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.CaseIncludedUser.TypeValue
        public var attributes: Datadog.CaseIncludedUserAttributes?

        public init(id: String, attributes: Datadog.CaseIncludedUserAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .user
        }

        private init(id: String, type: Datadog.CaseIncludedUser.TypeValue, attributes: Datadog.CaseIncludedUserAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.CaseIncludedUser.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseIncludedUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
