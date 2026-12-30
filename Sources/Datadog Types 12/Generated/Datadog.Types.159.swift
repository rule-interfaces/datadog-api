public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueUser: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IssueUserAttributes
        public var id: String
        public let type: Datadog.IssueUser.TypeValue

        public init(attributes: Datadog.IssueUserAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .user
        }

        private init(attributes: Datadog.IssueUserAttributes, id: String, type: Datadog.IssueUser.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IssueUser.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IssueUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
